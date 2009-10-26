Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2XAv-0008IN-NQ
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 17:32:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2XAu-0008I8-Ay
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:32:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2XAp-0008Hg-R7
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:32:24 -0400
Received: from [199.232.76.173] (port=35763 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2XAp-0008Hd-OT
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:32:19 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:46478)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <ciprian.craciun@gmail.com>) id 1N2XAo-0004Lw-RQ
	for grub-devel@gnu.org; Mon, 26 Oct 2009 17:32:19 -0400
Received: by ewy28 with SMTP id 28so5550812ewy.42
	for <grub-devel@gnu.org>; Mon, 26 Oct 2009 14:32:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=V2IXScrP6tIel7n5SXgkXVb3mcdKRYuPhqQcxrUzc+A=;
	b=HoK/KRoac3MBcMkBBOiPV2a4lruxDXnbhAOkbg4xrCTjdaU4ylQBT5advN4mAYhEf7
	UV2rBlUyUsxgsArjiKDF5ioAxFbyW+DVNohlHqAFzmMPJS4J8QFzt+Y8aeZPIDm4g+Re
	MSon/MBfv2Navx6DARCWAES96/lYAiqk+pie8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=A+35VsEUs76RCDK0G8okCtu49NsowvDDrOyfF9SmqxPMPoiaKFx1kLMfCtdg89WxCD
	B969rnnF4WvEFcQB2Vqmtf11F/PmhXztJ+nKtKBuI2qigIjte4/yJj7AgU7v4yWXVyp6
	TCNS0OU1K9e1/h8vE4oy+rJ29ZaeYKIJaBCg4=
MIME-Version: 1.0
Received: by 10.210.94.7 with SMTP id r7mr1643018ebb.36.1256592736001; Mon, 26 
	Oct 2009 14:32:16 -0700 (PDT)
In-Reply-To: <8e04b5820910261401r6a54d9aao35fd4c8b09493e05@mail.gmail.com>
References: <8e04b5820910261401r6a54d9aao35fd4c8b09493e05@mail.gmail.com>
Date: Mon, 26 Oct 2009 23:32:15 +0200
Message-ID: <8e04b5820910261432m61c0d8a8h574ef0af35e845df@mail.gmail.com>
From: "Ciprian Dorin, Craciun" <ciprian.craciun@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary=000e0cdf936aa820b40476dd4b9c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Fwd: Problems with linux and framebuffer
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 26 Oct 2009 21:32:24 -0000

--000e0cdf936aa820b40476dd4b9c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

    I've tried initially to send this email to the mailing list
without beeing subscribed. Now I've subscribed and send the email
again.

    Ciprian.

    P.S.: Is there any mailing list for Grub users?


---------- Forwarded message ----------
From: Ciprian Dorin, Craciun <ciprian.craciun@gmail.com>
Date: Mon, Oct 26, 2009 at 11:01 PM
Subject: Problems with linux and framebuffer
To: grub-devel@gnu.org


=C2=A0 =C2=A0Hello all!

=C2=A0 =C2=A0I've just installed Grub 1.97 on my laptop, and tried it... (I=
've
installed it manualy by calling grub-mkimage and grub-setup.)

=C2=A0 =C2=A0The problem is related with not beeing able to boot a Linux ke=
rnel
with framebuffer... (I've already tried the gfx dance...) :) (See the
attached config where I've commented the lines in discussion.)

=C2=A0 =C2=A0Can anyone send me a working grub.cfg example?

=C2=A0 =C2=A0Thanks,
=C2=A0 =C2=A0Ciprian.

--000e0cdf936aa820b40476dd4b9c
Content-Type: application/octet-stream; name="grub.cfg"
Content-Disposition: attachment; filename="grub.cfg"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_g19quzpt0

CnJvb3QgKGhkMCwxKQoKI2luc21vZCB2YmUKI2luc21vZCBmb250CiNpbnNtb2QgZ2Z4dGVybQoK
c2V0IGRlZmF1bHQ9MApzZXQgdGltZW91dD0yCnNldCBnZnhtb2RlPTEwMjR4NzY4CgojbG9hZGZv
bnQgL2dydWIvYm9vdC91bmlmb250LnBmMgojdGVybWluYWxfb3V0cHV0IGdmeHRlcm0KCm1lbnVl
bnRyeSAiQXJjaExpbnV4ICgyLjYuMzAuOS1lcmVidXMpIiB7CglzZXQgZ2Z4cGF5bG9hZD1rZWVw
CglsaW51eCAvbGludXgva2VybmVscy8yLjYuMzAuOS1lcmVidXMgcm9vdD0vZGV2L3NkYTQgcm8K
fQoKbWVudWVudHJ5ICJBcmNoTGludXggKDIuNi4zMC45LWVyZWJ1cykgc2luZ2xlIiB7CglsaW51
eCAvbGludXgva2VybmVscy8yLjYuMzAuOS1lcmVidXMgcm9vdD0vZGV2L3NkYTQgcm8gc2luZ2xl
Cn0KCm1lbnVlbnRyeSAiQXJjaExpbnV4ICgyLjYuMzAuNS1lcm9zKSIgewoJc2V0IGdmeHBheWxv
YWQ9a2VlcAoJbGludXggL2xpbnV4L2tlcm5lbHMvMi42LjMwLjUtZXJvcyByb290PS9kZXYvc2Rh
NCBybwp9CgptZW51ZW50cnkgIkFyY2hMaW51eCAoMi42LjMwLjUtZXJvcykgc2luZ2xlIiB7Cgls
aW51eCAvbGludXgva2VybmVscy8yLjYuMzAuNS1lcm9zIHJvb3Q9L2Rldi9zZGE0IHJvIHNpbmds
ZQp9Cg==
--000e0cdf936aa820b40476dd4b9c--


