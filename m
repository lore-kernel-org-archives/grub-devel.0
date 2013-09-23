Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VOBLm-0004Z9-TT
	for mharc-grub-devel@gnu.org; Mon, 23 Sep 2013 14:59:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOBLf-0004Xb-Mu
	for grub-devel@gnu.org; Mon, 23 Sep 2013 14:59:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOBLZ-00045K-TR
	for grub-devel@gnu.org; Mon, 23 Sep 2013 14:59:07 -0400
Received: from mail-qe0-x22b.google.com ([2607:f8b0:400d:c02::22b]:38714)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VOBLZ-000454-Oj
	for grub-devel@gnu.org; Mon, 23 Sep 2013 14:59:01 -0400
Received: by mail-qe0-f43.google.com with SMTP id gh4so2471349qeb.30
	for <grub-devel@gnu.org>; Mon, 23 Sep 2013 11:59:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=pDmdLdp7QOkMp7DtKooCpmHCsRQiqm6o4C1Jrvezgw4=;
	b=hcwhsQNNTzNE3fX7/6NnRazq3trSDp1kYZexjlYxRHKvjPVDmpTqZTv/kF5iIs/yzi
	dqg2dVO+rcootGuBmrw2jqzFNqSttdqPevkhkEVogE+2jpdVceEpHfUkb3nkzU4CQH6/
	6ba+HSUmyLNCh9m6q+Qau7QtvkWhlrAR4B89Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=pDmdLdp7QOkMp7DtKooCpmHCsRQiqm6o4C1Jrvezgw4=;
	b=gNyTdHKK/sYAm3hoPacOFg/FUqic5kegBP7mWNLo53+HSzc0ynZNCtWFZXOOUv+JqP
	89iy98YqP3zbvAqz3/Sn8y5JUEh0y3+ODuyqy6nbhwfh/QNfESyFqsfUlOKql+wcw5tT
	Ge175YG5Pn5mOW1rUayJtv85zw0TA1eW7/gerIlxlhuw4RP93/kzFH9XCtpPph48q0YY
	biYT7ANMJlCGWvCCRWilOgtKqUGYn3hEJpCs8l8N657huSn9KI1Qjw/JHPtmpDhQ1tKZ
	vhDzUq4eTL40qVIGQUZtSbEgmGvoKXjRTPlLJ041L64o5UZ6UUad+bxvfzy+N47/+I5N
	bqkg==
X-Gm-Message-State: ALoCoQmgxV513cW9Ne+YEmIuQTUtLY60TmcZjfLfZUM+FKtUgRaq30nqnPV7GTLozt/SjphyFQ/a
MIME-Version: 1.0
X-Received: by 10.229.191.7 with SMTP id dk7mr32230305qcb.4.1379962741003;
	Mon, 23 Sep 2013 11:59:01 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.206.130 with HTTP; Mon, 23 Sep 2013 11:59:00 -0700 (PDT)
X-Originating-IP: [83.66.202.198]
Date: Mon, 23 Sep 2013 21:59:00 +0300
X-Google-Sender-Auth: tJwEZIRIK0AusVNrFpASbU-Fm7U
Message-ID: <CAPSTsksxvxjfjRNAKRzuEeb534OxyVE77XjEN1pVAh7Q1Ej4gg@mail.gmail.com>
Subject: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 23 Sep 2013 18:59:13 -0000

>>  This doesn't demonstrate anything else than that you didn't use tools
correctly. It's:  grub-probe -d /dev/ada0p2

Thank you very much - I ran the command you instructed and see that
the FS is identified correctly.
$ grub-probe -d /dev/ada0p2
zfs

I cannot, however, boot from grub directly into zfs-root. After the
grub menu comes up, and I fall to command-prompt, listing the drives
shows no ZFS paths and the various menu variations I have tried do not
work.

Unfortunately, there is not much accurate documentation for
FreeBSD+ZFS+grub, and the linux solutions to the problem do not work
for FreeBSD.

The main problem form the grub loader / command line, is that I cannot
get any code loaded which is located on a ZPOOL:

menuentry 'FreeBSD-ZFS' {
    insmod zfs
    set root=3D'hd0,gpt2'
    kfreebsd /boot/loader      }

Fails because grub cannot find bootloader and gives "no such file" error.
Please let me know what =C4=B1ther info I can provide to debug the problem.

