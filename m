Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VFIlx-0000Gx-EZ
	for mharc-grub-devel@gnu.org; Fri, 30 Aug 2013 03:05:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50951)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFIlq-0000Gi-MA
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:05:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFIld-0008Hd-2W
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:05:26 -0400
Received: from mail-ve0-x229.google.com ([2607:f8b0:400c:c01::229]:45408)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VFIlc-0008HP-SX
	for grub-devel@gnu.org; Fri, 30 Aug 2013 03:05:13 -0400
Received: by mail-ve0-f169.google.com with SMTP id db10so1089500veb.14
	for <grub-devel@gnu.org>; Fri, 30 Aug 2013 00:05:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=+aorHkLKrjFIST9tCGWY1SF2BuBBxliPR9yuQ+hX8FM=;
	b=GrUPNQtyfWKcj1VpOheBucrtsd8a3OCow8CGV+3/VCU9tw2xgt5a84tEcDVfjHj2V/
	YGOhZOGSJacqDI6oED3ZYnNGzSHSMbTyhXkiJs1kTs0bRe3NNEQaTSueiSQE6EESwaSD
	OY62PhUymlncsX1YP7tkLDJyMUSf1pNFJfTIM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=+aorHkLKrjFIST9tCGWY1SF2BuBBxliPR9yuQ+hX8FM=;
	b=gdHDpAkRyZwQj7SDyxJFfOBV+KqqN6bi9MRi/i4W4XhGHUTNH6GWBtbdEWbzWPXuQL
	LNLQ4XGebAI9Py5y0fOgsul7SM3vYYJE9QHTigfzr4SXJ70nd5/87LG61K8oTuMD8vpC
	4ERFIO71akmaE2/91R+lNtLUMAr6qZuSBI4zNx44AOu/8SpPsXxRuIVmTqNzRNex0Kil
	wn9ChxhDNlRZPiLIuTxuOufNcFxohj54RvnCl2csihrn3h194AzRdGATSGAR/ncmwqNU
	XN32hBYbA4mXsRkhX5XbR/opAyB2Ay0KJX1ZdaD62+elWrQAaRx7zrRaB3BlZmIjskuG
	wyHA==
X-Gm-Message-State: ALoCoQm9SKCI7ZMT8UK3W6GGzaCx1oJdmRAkAvD6ibAtjAnlt8GxbnBsHA2+QiUAhnoiGGBkfSlj
MIME-Version: 1.0
X-Received: by 10.220.145.132 with SMTP id d4mr6954689vcv.9.1377846312201;
	Fri, 30 Aug 2013 00:05:12 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.220.76.68 with HTTP; Fri, 30 Aug 2013 00:05:12 -0700 (PDT)
X-Originating-IP: [83.66.201.163]
Date: Fri, 30 Aug 2013 10:05:12 +0300
X-Google-Sender-Auth: B5GhDVYaViq1FZHJ3Vqs7bh6fUA
Message-ID: <CAPSTsktkXc+fbL8QEVx7UoivA2UVh6amN2awXLkeiTo5fyTyhg@mail.gmail.com>
Subject: grub2 boot freedos kernel.sys
From: Beeblebrox <zaphod@berentweb.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=047d7b34347cfe8dc504e524d79b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::229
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
X-List-Received-Date: Fri, 30 Aug 2013 07:05:32 -0000

--047d7b34347cfe8dc504e524d79b
Content-Type: text/plain; charset=ISO-8859-1

Len & Vladimir:

I just sent a repeat of the first message by mistake - please disregard.

>> You are trying to make it way too complicated. DOS doesn't like
complicated.

I'm fine with that. I just went about it in that manner because I was not
very sure how to get this done and more or less fumbling around.

>> I think the most practical thing to do would be to make a bootable USB
key and use that along with the USBASPI.SYS driver to get access to the
rest of the USB key after booting DOS.

You of course mean by this that I would have to have a dedicated USB drive
just for this task - is that correct? I really don't want to have a USB
dedicated and limited to upgrading of BIOS.

>>* You can always modify FreeDOS to* >* suit your needs

*
*Just to confirm: What I am trying to get done is possible then? Not that I
want to make things complicated, I just want to be able to use a
grub2-bootlader USB to multi-boot various tools (including BIOS flash
utility from dos).
*
*Sadly, flashrom does not work on my hardware as yet.
*
*Thanks again.
*
*
*

--047d7b34347cfe8dc504e524d79b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div><div><div>Len &amp; Vladimir:<br><br><=
/div>I just sent a repeat of the first message by mistake - please disregar=
d.<br><br>&gt;&gt; You are trying to make it way too complicated.  DOS does=
n&#39;t like
complicated.<br><br></div>I&#39;m fine with that. I just went about it in t=
hat manner because I was not very sure how to get this done and more or les=
s fumbling around.<br><br>&gt;&gt; I think the most practical thing to do w=
ould be to make a bootable USB
key and use that along with the USBASPI.SYS driver to get access to the
rest of the USB key after booting DOS.<br><br></div>You of course mean by t=
his that I would have to have a dedicated USB drive just for this task - is=
 that correct? I really don&#39;t want to have a USB dedicated and limited =
to upgrading of BIOS.<br>
<br>&gt;&gt;<i> You can always modify FreeDOS to</i>
&gt;<i> suit your needs<br><br></i></div><i>Just to confirm: What I am tryi=
ng to get done is possible then? Not that I want to make things complicated=
, I just want to be able to use a grub2-bootlader USB to multi-boot various=
 tools (including BIOS flash utility from dos).<br>
</i></div><i>Sadly, flashrom does not work on my hardware as yet.<br></i></=
div><i>Thanks again.<br></i><div><div><div><i><br></i></div></div></div></d=
iv>

--047d7b34347cfe8dc504e524d79b--

