Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ni3YQ-0002EB-E8
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2010 05:24:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ni3YN-0002Cs-58
	for grub-devel@gnu.org; Thu, 18 Feb 2010 05:24:15 -0500
Received: from [140.186.70.92] (port=50008 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ni3YM-0002CI-88
	for Grub-devel@gnu.org; Thu, 18 Feb 2010 05:24:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1Ni3YI-0005mm-2q
	for Grub-devel@gnu.org; Thu, 18 Feb 2010 05:24:14 -0500
Received: from gv-out-0910.google.com ([216.239.58.186]:16739)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <robo.om1ld@gmail.com>) id 1Ni3YH-0005md-UU
	for Grub-devel@gnu.org; Thu, 18 Feb 2010 05:24:10 -0500
Received: by gv-out-0910.google.com with SMTP id c17so193752gvd.17
	for <Grub-devel@gnu.org>; Thu, 18 Feb 2010 02:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=848tCyKaqJphch47wG1riKHebJP8hEgLTpXg+mWMryw=;
	b=gifDs8V+8k6pdHbhCCgNb2ZeNBwfKYAmb6ZVp/daTRGJf07a9zQSrbCLMcaPw3TlBb
	1Z9Jbtlc4Mh+R8+AGp6LmDzWIrZWlvP+/Ebkh73L9E6onLC2rzBKe7k1w/Jl45cyB1es
	YjeHCQ3/0YuKbcwUZJjbcsGGMsefY1wEnC3XI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=HUqBQ5fZ0S0Gpz/QU2Td5mlBxju+7h3MVgIFCBeFaj3KFZJ9HKNT0GVbhKvAncrv+b
	kJxsaYCRYd3xcBeXQE3WYg2EiJKhIH8yUECMl04tzc2RPGOkX2DEMYItzrjSQI6jqmVA
	7g8NLJ53vgGlrrZ38hQ776IKwfgOfOYuBzMWk=
MIME-Version: 1.0
Received: by 10.103.205.11 with SMTP id h11mr6836694muq.110.1266488648580; 
	Thu, 18 Feb 2010 02:24:08 -0800 (PST)
Date: Thu, 18 Feb 2010 11:24:08 +0100
Message-ID: <fecbf8581002180224id69f632h25de19c656c4f8e0@mail.gmail.com>
From: Robo L <robo.om1ld@gmail.com>
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0023541861b402c0ba047fdd5e7f
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Lead-up message 'Welcome to GRUB!' inverted text printed lowlevel
	via BIOS ?!?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 18 Feb 2010 10:24:15 -0000

--0023541861b402c0ba047fdd5e7f
Content-Type: text/plain; charset=ISO-8859-1

Hi All

I have a problem with remove the message "Welcome to GRUB!" in text Mode.
In source 1.96 I remove Welcome text message, when call function
grub_printf().
In gfx mod is all OK, but If I not initialize gfx mode grub steel show
"Welcome to GRUB!" inverted (black on white)

I mean, that Grub print via lowlevel printig (int 0x10) with proprietary
string data.

Please can You tell me what is a reason? How is a solution? Is it a correct
by the licence?

Many thanks

Robo

-- 
-----------------------------------------
E=mc2

--0023541861b402c0ba047fdd5e7f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<span class=3D"Apple-style-span" style=3D"font-family: &#39;courier new&#39=
;, monospace; font-size: 13px; border-collapse: collapse; ">Hi All<div><br>=
</div><div>I have a problem with remove the message &quot;Welcome to GRUB!&=
quot; in text Mode.</div>
<div>In source 1.96 I remove Welcome text message, when call function grub_=
printf().</div><div>In gfx mod is all OK, but If I not initialize gfx mode =
grub steel show &quot;Welcome to GRUB!&quot; inverted (black on white)</div=
>
<div><br></div><div>I mean, that Grub print via lowlevel printig (int 0x10)=
 with proprietary string data.=A0</div><div><br></div><div>Please can You t=
ell me what is a reason? How is a solution? Is it a correct by the licence?=
<br clear=3D"all">
<br></div><div>Many thanks</div><div><br></div><div>Robo</div></span><br>--=
 <br>-----------------------------------------<br>E=3Dmc2<br>

--0023541861b402c0ba047fdd5e7f--


