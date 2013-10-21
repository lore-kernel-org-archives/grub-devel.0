Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYH2f-0006Le-HN
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2013 11:05:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47498)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VYH2Z-0006Jm-LC
	for grub-devel@gnu.org; Mon, 21 Oct 2013 11:05:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VYH2U-0000MQ-RM
	for grub-devel@gnu.org; Mon, 21 Oct 2013 11:05:07 -0400
Received: from mail-wg0-x22e.google.com ([2a00:1450:400c:c00::22e]:33835)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vengantivijay@gmail.com>) id 1VYH2U-0000D6-Jn
	for grub-devel@gnu.org; Mon, 21 Oct 2013 11:05:02 -0400
Received: by mail-wg0-f46.google.com with SMTP id m15so6665894wgh.25
	for <grub-devel@gnu.org>; Mon, 21 Oct 2013 08:04:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to:content-type;
	bh=RV3z+kwLsUcVRYC193OYjbDCkyILK00lJEFsrOf4F1g=;
	b=ZF6rBRl115oPGDr2W5JzsrTQMGH3VjnjnnLuuf//xQ/8hqpuvxr3N6+b/cgB30X83B
	T06moVsZ7/oENM4NIHzehKyY0eXl+7YBY2Xvf3X4zXVYohZ5tFXL8YDHuQR/80kHL3yt
	JFTLeB/noFbyUP5cPVLENAbGWmsfaIsIgva6AamHxG/0oY0Inf8CIBsk7JQKKvYYvmiQ
	tXTcKGDhJEcSjghgUXP3oUxyYd+ob0En6C9YjjrraWCf+OVyqddGTPaqO2ycnAM4yUpC
	rUx1raKC9KhlXxARGMvzLOJbt/nD30QFmRyLDLG+l/3mgqM6pSArHU3Y4+j9dVtVyInP
	vrbQ==
X-Received: by 10.180.219.33 with SMTP id pl1mr10330192wic.49.1382367895453;
	Mon, 21 Oct 2013 08:04:55 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.216.194.10 with HTTP; Mon, 21 Oct 2013 08:04:15 -0700 (PDT)
From: Vijayakumar Venganti <vengantivijay@gmail.com>
Date: Mon, 21 Oct 2013 20:34:15 +0530
Message-ID: <CACixeCg_=W2kwKFqzwj+8nNHA=nYw+MKVpWiqzc=ugBJWhFDqQ@mail.gmail.com>
Subject: Adding secure boot to the GRUB
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a1134c9285b88b204e9419b1c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::22e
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
X-List-Received-Date: Mon, 21 Oct 2013 15:05:12 -0000

--001a1134c9285b88b204e9419b1c
Content-Type: text/plain; charset=ISO-8859-1

Hi Friends,

I want to add "secure boot" library to the GRUB boot loader to sign the
linux image.

My secure boot code base is
       Secure boot Directoty -> contains set of .C and .H file and a "Make
file" which generates a BINARY under  /bin folder.
When it is integrated with GRUB i want to pass the linux image to the
secure boot binary to sign the Linux image.


So my question is how to integrate the Secureboot Library into GRUB so that
every time when grub starts,Secure boot library has to be recompiled and
generate the secure boot BINARY which can sign the linux image.

I will be grateful for the immediate response as i am blocked on this issue.

Thanks in Advance,
Vijay

--001a1134c9285b88b204e9419b1c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Friends,<div><br></div><div>I want to add &quot;secure =
boot&quot; library to the GRUB boot loader to sign the linux image.</div><d=
iv><br></div><div>My secure boot code base is=A0</div><div>=A0 =A0 =A0 =A0S=
ecure boot Directoty -&gt; contains set of .C and .H file and a &quot;Make =
file&quot; which generates a BINARY under =A0/bin folder.=A0</div>

<div>When it is integrated with GRUB i want to pass the linux image to the =
secure boot binary to sign the Linux image.<br></div><div><br></div><div><b=
r></div><div>So my question is how to integrate the Secureboot Library into=
 GRUB so that every time when grub starts,Secure boot library has to be rec=
ompiled and generate the secure boot BINARY which can sign the linux image.=
</div>

<div><br></div><div>I will be grateful for the immediate response as i am b=
locked on this issue.</div><div><br></div><div>Thanks in Advance,</div><div=
>Vijay</div><div><br></div></div>

--001a1134c9285b88b204e9419b1c--

