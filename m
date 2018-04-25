Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fBATa-0007OR-Ur
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 22:48:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40795)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fBATZ-0007OG-6k
	for grub-devel@gnu.org; Tue, 24 Apr 2018 22:48:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1fBATY-0006Rm-2A
	for grub-devel@gnu.org; Tue, 24 Apr 2018 22:48:09 -0400
Received: from mail-ot0-x22c.google.com ([2607:f8b0:4003:c0f::22c]:44754)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1fBATX-0006RS-Ri
	for grub-devel@gnu.org; Tue, 24 Apr 2018 22:48:07 -0400
Received: by mail-ot0-x22c.google.com with SMTP id g7-v6so14462402otj.11
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 19:48:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:from:date:message-id:subject:to;
	bh=060AJxLBlqtEDz2QdkhOdVN5nB0+Pn8/FK7DyATsdDU=;
	b=PSDP/JvKYT6Jsz6fpGp4SzVO4rbBjbIx37eL72LyHLMMFf+GJiRykuTMAav9wJFjHj
	bX33T/911R8SA2x9caPCb+By1bYkdZ4dh19IqjyNd4QuBqNgFXk23cl6gFm8IejtBhvm
	61PmoySmdF3C+CeP7gMwTF2npw6qxd5cqzRXeFwCOKMA7CMybGblj2TGtvINju3ENVNx
	K2h/UVvwqteyMJPCq9MB3tb2VCMs9SPB/OO4O+hK9RQZbc18gjnrKQo5Hb3EAAhs8LD/
	jN3c0iniBw4YuW0I+OtxW0oVJtquwePOUTLv3rAPgJ/BxnV00BHar8GOHRmmm4/WbAZa
	xzcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:from:date:message-id:subject
	:to; bh=060AJxLBlqtEDz2QdkhOdVN5nB0+Pn8/FK7DyATsdDU=;
	b=JaelBgwToDTTmrP4BTVYPom0qISzlV1l5YR7NCpLGre6FipHPpZuV/cgDHM0OcGh7e
	CzIVafuRI8VuUBx3hylO7oBZlGhWeNd1kfPHH9XsZEdvXxFG5eMijfY539V5jMq9XabP
	kYhOtCcn0L7bEP1mtU5v1gjd5GzWs/ELaHZiTO0vtcx9HyVs5+SATFClptw1b0W7JCw/
	/Kz51lkgFrlChPSexvnu+tV4t6Az8KuUvVKCFAosxArIJPx2p67XlaPJMseZj0m00LEn
	Q+owtHAmHz1rG0s3LfJgcxO5O+jkEJtay6XtQ48Rg+WT2aHd3NBh2RQEruqb+gXRuQWi
	6IOw==
X-Gm-Message-State: ALQs6tDWYiShEEoObHUo2/ZPUwauecV3oLZmuzK9osNQKGfsn3No4ViT
	0lY5d0gcybxIkozls5b8kexzvU0kiQzmd9SUA4dv2ZPq2N8=
X-Google-Smtp-Source: AB8JxZpeCIdvyc9rDYxkW5ykvEGc89rizfTvxwfIg4vInqhIySQA8ubbKMdUGW+WRFtZglwBpQaQrpVei0rDJFsOOVg=
X-Received: by 2002:a9d:2687:: with SMTP id
	l7-v6mr14213221otb.97.1524624486290; 
	Tue, 24 Apr 2018 19:48:06 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:a9d:769:0:0:0:0:0 with HTTP;
	Tue, 24 Apr 2018 19:48:05 -0700 (PDT)
X-Originating-IP: [2601:282:700:8c78::117f]
From: Chris Murphy <lists@colorremedies.com>
Date: Tue, 24 Apr 2018 20:48:05 -0600
X-Google-Sender-Auth: 0cNqwp45uReStZOj8dfu7OEL9Q4
Message-ID: <CAJCQCtS9vaFy6DmnGZQ8V6G4zMtnOAfzqLuwwjy_=9FcLyYa2A@mail.gmail.com>
Subject: grub-mkconfig does not fsync() or sync() - can result in boot failure
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ebe9a1056aa34c66"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Apr 2018 02:48:10 -0000

--000000000000ebe9a1056aa34c66
Content-Type: text/plain; charset="UTF-8"

Hi,

I've done a 'strace -ff -o stracegrub.out grub-mkconfig' and there is no
fsync() or sync() at all, so this does not seem crash safe for either
non-journaled or journaled file systems.

The most typical result is the grub.cfg is stale, the grub.cfg.new is
truncated. This isn't in a state a lot of users will even understand, it's
going to be a silent failure by booting an older kernel. And many distros
hide the menu by default so a user would not know unless they go looking
for a problem.

Note that fsync() is not adequate for journaled file systems, changes might
only be in the journal which GRUB does not read, so it can still see stale
data until kernel code does log replay and fixes up the file system for
GRUB to read at the next reboot.

And there's a further adorable aspect of XFS where sync() behaves the same
way, only log replay makes the file system consistent. ext4 and Btrfs
appear to flush everything on sync().

XFS devs have insisted this is correct behavior, that the file system
metadata is all on disk, and it's not their problem GRUB can't do log
replay, if GRUB requires the log flushed, then it needs to call
FIFREEZE/FITHAW. No joke.

Hence I filed this bug a few months ago.
https://savannah.gnu.org/bugs/index.php?52657

Anyway, in my limited testing, just adding sync on the 3rd to last line of
grub-mkconfig, right above

gettext "done" >&2

fixes this problem on all file systems except XFS, which is a lot better
than nothing. I really don't think it's ok for grub-mkconfig to assume
something else is going to properly sync, unmount, or remount-ro whatever
file system the grub.cfg is being written to. grub-mkconfig needs to take
responsibility for its own action, and ensure complete and full commit of
its changes before exit.

Thanks,

-- 
Chris Murphy

--000000000000ebe9a1056aa34c66
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div>Hi,<br><br></div>I&#39;ve done a &#39;=
strace -ff -o stracegrub.out grub-mkconfig&#39; and there is no fsync() or =
sync() at all, so this does not seem crash safe for either non-journaled or=
 journaled file systems.<br><br></div>The most typical result is the grub.c=
fg is stale, the grub.cfg.new is truncated. This isn&#39;t in a state a lot=
 of users will even understand, it&#39;s going to be a silent failure by bo=
oting an older kernel. And many distros hide the menu by default so a user =
would not know unless they go looking for a problem.<br><br></div><div>Note=
 that fsync() is not adequate for journaled file systems, changes might onl=
y be in the journal which GRUB does not read, so it can still see stale dat=
a until kernel code does log replay and fixes up the file system for GRUB t=
o read at the next reboot.<br><br></div><div>And there&#39;s a further ador=
able aspect of XFS where sync() behaves the same way, only log replay makes=
 the file system consistent. ext4 and Btrfs appear to flush everything on s=
ync().<br><br></div><div>XFS devs have insisted this is correct behavior, t=
hat the file system metadata is all on disk, and it&#39;s not their problem=
 GRUB can&#39;t do log replay, if GRUB requires the log flushed, then it ne=
eds to call FIFREEZE/FITHAW. No joke.<br><br></div><div>Hence I filed this =
bug a few months ago.<br><a href=3D"https://savannah.gnu.org/bugs/index.php=
?52657">https://savannah.gnu.org/bugs/index.php?52657</a><br><br></div><div=
>Anyway, in my limited testing, just adding sync on the 3rd to last line of=
 grub-mkconfig, right above<br><br>gettext &quot;done&quot; &gt;&amp;2<br><=
br></div><div>fixes this problem on all file systems except XFS, which is a=
 lot better than nothing. I really don&#39;t think it&#39;s ok for grub-mkc=
onfig to assume something else is going to properly sync, unmount, or remou=
nt-ro whatever file system the grub.cfg is being written to. grub-mkconfig =
needs to take responsibility for its own action, and ensure complete and fu=
ll commit of its changes before exit.<br></div><div><br></div><div>Thanks,<=
br clear=3D"all"></div></div><div><div><div><div><div><div><br>-- <br><div =
class=3D"gmail_signature">Chris Murphy</div>

</div></div></div></div></div></div></div>

--000000000000ebe9a1056aa34c66--

