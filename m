Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pQRIZ-0003Lm-5J
	for mharc-grub-devel@gnu.org; Fri, 10 Feb 2023 06:10:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pQRIX-0003LW-HW
 for grub-devel@gnu.org; Fri, 10 Feb 2023 06:10:33 -0500
Received: from mout.gmx.net ([212.227.15.15])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1pQRIV-0007pJ-QG
 for grub-devel@gnu.org; Fri, 10 Feb 2023 06:10:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net; s=s31663417;
 t=1676027430; bh=PZovi+hs6UGfk9S20J1MFmgz+mEf0/OtZmq97/YPDrk=;
 h=X-UI-Sender-Class:Date:From:To:Subject;
 b=f4m1T6Ur9Tn1wRPGvYoxhmrPAWFa+FeUhUQDGAQTtVREeOFxlAuSe63I61stCnHwU
 HNID/HjJLxFa5eZ1aZpf68CGLOPNQVXnhmOcZvd8WZO8+sso2nWnlQpBPMobvvv9Cs
 zgcrtpcHona8igJ2ACJa7Fjm4xpAAQjOOvnx10mv/5lbQyQ8xaM2XemOemYBr0lAT+
 3/3cqCFw4xoIRdkHsnUgoT4fJ6fVqoY4JpqoC/1B2AN8UU6gqVU/6YP19Id6f42V6Z
 Ub33i/buYHJLErpj13SpCjDdLv6v+FhmOBHnuPFTQia9pQJ6O91H9QnJwLjthZlOgQ
 DZdof3Ynek0hg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.243.254]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1M8QS2-1pUr9J48rw-004TTo for <grub-devel@gnu.org>; Fri, 10 Feb 2023 12:10:30
 +0100
Date: Fri, 10 Feb 2023 12:10:39 +0100
From: "Thomas Schmitt" <scdbackup@gmx.net>
To: grub-devel@gnu.org
Subject: make check: grub-mkrescue fails missing unicode.pf2. Leftovers in /tmp
Content-Type: text/plain; charset="utf-8"
Message-Id: <13303390270227427405@scdbackup.webframe.org>
X-Provags-ID: V03:K1:Jnz3kJ1Z6ToMpfXCppAFALk+/KxGLA8u68wI0/141zYBsu5BjmY
 2HMgxj8+9Oij+48zi9RQLR2E3uIEPMu4a+uaTsZEwiNBuFNi7/ha5m6oMM8Eg9E4XJu2pGW
 Sqra3jM4B6uDkYp0xAgb2xqE/SEA5zeKvP2Z2HW63BWL3GNXXMRYbh4qag9FqSMQbe16iOl
 TL+WKfhJIjP2RkalwO4Jw==
UI-OutboundReport: notjunk:1;M01:P0:Zu/ar2wssOg=;qs2dJE+EjTtVuu5Y8hWCLokKhiP
 gmlkm+EocHXl2Xb+bwHSHXOfnzQc/k/D3OG6BZs1Dvz9c2H1MSkfgw2lPxzL0wF/n1jhuMHfj
 j/AjYsMGrwCxLyi1fNQMzNRXC3uxuAC9slI4VzLpduj4fUGomVV9iy1ARbyVewq/zY0GXpPcL
 9iw8h1NnhR/tfYCm9tvfMRnfoEDz2845lEEXk9xT05aM0tOleNs52tT6sd8suztt5QMopTfQJ
 RO6ldJOuhoogIIcR3cEoEgCuKUWzJmlWE9ku3/sk3SmADq6TkFjfubcTi+7F54qhaTisexEnP
 lDjTgp3aOo+h/w5laXIt+Jyl6rV7eIewAElYDm79ORsNfquVqF0WuF6tU8QogGQ2me1SF2Zfh
 /i4/m3VDyAUcjmnaPmc0CDq07LR18pGB8hzq7iTLHZ7Tg0Aew/UfjR6zWU+cWV5NM5yz8H2k3
 ZRPQ54oSH+y21pyErCPIYqfYMV7DNPDZk4IM9LK/Ytj9h42OcOv1phToBWfc1VxAMbuYDhq6G
 IS6q2ZJ9tfwxf4OkpLQj/B3oDT/QtR2F49vVK2Pwa92iUXONV3BqGdVWosUndTDeBP320q60t
 FQow2MuMq6M9TzljOrNKWB1uC0Nnw6ACA3jtpaBVvaD3xQg590ChgeET5Q7ImW9A5fmmi6Mz5
 jQwcwPVQ+HpJHukliFQBgPosYynufYvXNp4jTB2kC7JxiDb+Q1Btg9VN4m8BJvQjvY8M4vIvl
 qTlwHFhAkfibR1xL6/zalTCpw6Uj7/Ee7yn3mrV7FvcJXaovjRdArnS0kcPWyxt3kdStbFgiY
 bAV21zL4G1TeF5N4AK4x6y2co9I/h55qETXgZgNkaicDFHLLPZRUVqSe05wsMWOph0uIOecNE
 CjY5dxa47jN/uaT0lTwQ7nUOjEVTFDYnbOxjrg65P1/oHtTMlVUg8bR+ZygtaKakqMPp4SvrI
 3Xd6pc3WJbMHU2tCx0wpTS6jj/k=
Received-SPF: pass client-ip=212.227.15.15; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 10 Feb 2023 11:10:33 -0000

Hi,

i encountered some stumblestones after running "make check":

-------------------------------------------------------------------------
I see in file ./test-suite.log :

  FAIL: grub_func_test
  ====================

  xorriso 1.5.2 : RockRidge filesystem manipulator, libburnia project.
  ...
  xorriso : FAILURE : Cannot determine attributes of source file '[...]/unicode.pf2' : No such file or directory
  ...
  ./grub-mkrescue: error: `xorriso` invocation failed
  .
  FAIL grub_func_test (exit status: 1)

Instead of "[...]/" before "unicode.pf2" the log shows the absolute path
of the local git repository of GRUB.
I do not see a file unicode.pf2 anywhere in the repo tree after "make".

I ran "make check" as ordinary user. But it would be strange if the
existence of that file depends on superuser powers.

-------------------------------------------------------------------------
The /tmp directory is full of "grub" directories, like:

  drwx------ 2 thomas thomas      4096 Feb 10 09:54 grub-shell.0DW38c5CQP

They are mostly empty, except a few with sub-directory "netdir":

  /tmp/grub-shell.OS3deKSNYs:
  total 4
  drwxr-xr-x 3 thomas thomas 4096 Feb 10 10:25 netdir

and some with more content:

  /tmp/grub-shell.wi7ZdDgpLf:
  total 12
  -rw-r--r-- 1 thomas thomas  347 Feb 10 10:25 grub.cfg
  drwxr-xr-x 2 thomas thomas 4096 Feb 10 10:25 rom_directory
  -rw-r--r-- 1 thomas thomas   20 Feb 10 10:25 testcase.cfg

The timestamps of a group of data files in /tmp suggests that they stem
from the "make check: run, too:

  -rw-r--r-- 1 thomas thomas     17408 Feb 10 10:13 tmp.2XL4eFJ59j


(No .iso files are to see. I looked into /tmp after realizing that those
would not appear in the repo but in /tmp.)

-------------------------------------------------------------------------
And a noob question:

Is there a way to only run the iso9660_test with all surrounding code
of "make check" being in effect ?
(I looked into Makefile but got stuck when looking for the entrails of
target "check-recursive".)


Have a nice day :)

Thomas


