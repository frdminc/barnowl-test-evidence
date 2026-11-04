use utf8;
sub mkz { my %a=@_; BarnOwl::Message->new(type=>'zephyr', class=>'message', instance=>'personal', opcode=>'', realm=>'EXAMPLE.ORG', zsig=>'test', auth=>'YES', login=>'none', time=>scalar(localtime), unix_time=>time, hostname=>'host.example.org', direction=>'in', private=>0, recipient=>'', %a); }
BarnOwl::command('filter wordwrap class ^wrap-test$');
BarnOwl::queue_message(mkz(class=>'wrap-test', instance=>'accents', sender=>'alice', body=>join(' ', ('café') x 18)));
BarnOwl::queue_message(mkz(class=>'wrap-test', instance=>'cjk', sender=>'alice', body=>join(' ', ('漢字テスト') x 14)));
BarnOwl::queue_message(mkz(class=>'wrap-test', instance=>'emoji', sender=>'alice', body=>join(' ', ("\x{1F600}\x{1F600}") x 22)));
BarnOwl::queue_message(mkz(class=>'wrap-test', instance=>'mixed', sender=>'alice', body=>join(' ', ("ok\x{1F44D}\x{1F680}\x{2615}") x 20)));
