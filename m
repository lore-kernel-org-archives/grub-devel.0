Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PgXZo-0000aI-IV
	for mharc-grub-devel@gnu.org; Sat, 22 Jan 2011 02:08:00 -0500
Received: from [140.186.70.92] (port=41379 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PgXZm-0000Zw-3P
	for grub-devel@gnu.org; Sat, 22 Jan 2011 02:07:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1PgXZk-0005Dj-O5
	for grub-devel@gnu.org; Sat, 22 Jan 2011 02:07:58 -0500
Received: from mail-iw0-f169.google.com ([209.85.214.169]:45902)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1PgXZk-0005DX-KJ
	for grub-devel@gnu.org; Sat, 22 Jan 2011 02:07:56 -0500
Received: by iwn40 with SMTP id 40so2880253iwn.0
	for <grub-devel@gnu.org>; Fri, 21 Jan 2011 23:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=ThLE5bfFvJGsKKg0eWPHSf2ImQa45/afiS9Zxt5XGco=;
	b=CMut4dkcK4WdPfxv4zNNpkcgIpOvWmFwZ527QM2WcItSyZEkJ4D/uQ12l42TLnO8nS
	wXIiESSdNdz6R26J2PsUbmp5hwQfj9f64QN4KRLL/QiY40WTsYeyGp39UwJHlu6J7ut1
	VtD4zYBIU9Bla/Z51kCpKouIWOB8k1Pf3aRUg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=Bkwl9T7RUTdY38B75tNba7bSZKltNgywRlVDU/BAbWNz1LeFlOSjhCUJOFFnmMUbDn
	R6rYelPn/aC3kqduCWyFYgOMFYbEcM11VKRjisUhNaoIP/QqjkxlnXjLTQHKoE93lVtr
	KWk0m7LeSTL2Hm3XRzCiBVFWkv1sG+wpw37k8=
Received: by 10.42.174.129 with SMTP id v1mr1957866icz.54.1295680074886; Fri,
	21 Jan 2011 23:07:54 -0800 (PST)
MIME-Version: 1.0
Received: by 10.42.136.69 with HTTP; Fri, 21 Jan 2011 23:07:34 -0800 (PST)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sat, 22 Jan 2011 12:37:34 +0530
Message-ID: <AANLkTi=cpQzXZ80ii4fjBCXRzd1mBOiE=5=bKyD9b7jw@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 x64 uefi 2.x boot failure
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 22 Jan 2011 07:07:59 -0000

Hi phcoder,
                  This mail is regarding the grub2 efi tarball I sent
you about missing reloc and other info while comparing elilo and
grub2. Can you please test the tianocore duet UEFI 2.3 x86_64 build
floppy image from
https://github.com/skodabenz/Tianocore_DUET_memdisk_compiled/zipball/master
(qemu ovmf build fails for now) with grub2 efi 1.99~rc1. I also have a
similar bug which an Archlinux x86_64 user reported with Asus P8P67-m
PRO motherboard running AMI Aptio x86_64 UEFI firmware (
https://bbs.archlinux.org/viewtopic.php?pid=881606#p881606 ). Thanks
in advance.

Regards.

Keshav

