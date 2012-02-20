Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RzKFL-0004FQ-3C
	for mharc-grub-devel@gnu.org; Sun, 19 Feb 2012 22:49:03 -0500
Received: from eggs.gnu.org ([140.186.70.92]:40195)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RzKFI-0004Ek-IW
	for grub-devel@gnu.org; Sun, 19 Feb 2012 22:49:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RzKFH-0007KD-69
	for grub-devel@gnu.org; Sun, 19 Feb 2012 22:49:00 -0500
Received: from mail-tul01m020-f169.google.com ([209.85.214.169]:34067)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jordan.uggla@gmail.com>) id 1RzKFH-0007Iz-2d
	for grub-devel@gnu.org; Sun, 19 Feb 2012 22:48:59 -0500
Received: by obbta7 with SMTP id ta7so8088194obb.0
	for <grub-devel@gnu.org>; Sun, 19 Feb 2012 19:48:58 -0800 (PST)
Received-SPF: pass (google.com: domain of jordan.uggla@gmail.com designates
	10.60.4.106 as permitted sender) client-ip=10.60.4.106; 
Authentication-Results: mr.google.com;
	spf=pass (google.com: domain of jordan.uggla@gmail.com
	designates 10.60.4.106 as permitted sender)
	smtp.mail=jordan.uggla@gmail.com;
	dkim=pass header.i=jordan.uggla@gmail.com
Received: from mr.google.com ([10.60.4.106])
	by 10.60.4.106 with SMTP id j10mr8400315oej.47.1329709738279 (num_hops
	= 1); Sun, 19 Feb 2012 19:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=xlaFnfumZvSwPdSBIoSyTtt8VAcsHhXW03EMe5UEPy0=;
	b=BuIxSQzUQseF57aV//ThPmqMQRWGtuaAMA3FVcTQwjikbBThblrRldc8zr57kUfAzg
	IQpKDrcB5sxg5ZTHICxBV7XDd6e4juQfY2naxWpJb8RWeezTqmvvBm8diAvB+fGLcdMd
	oXz4X3CAm/JbmvAaxaU81Ubx6VPr8ysb93Bf8=
Received: by 10.60.4.106 with SMTP id j10mr7225726oej.47.1329709738233; Sun,
	19 Feb 2012 19:48:58 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.49.233 with HTTP; Sun, 19 Feb 2012 19:48:18 -0800 (PST)
In-Reply-To: <1329518507.85889.YahooMailNeo@web125701.mail.ne1.yahoo.com>
References: <1329518507.85889.YahooMailNeo@web125701.mail.ne1.yahoo.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Sun, 19 Feb 2012 19:48:18 -0800
Message-ID: <CAHh2SOQMSL7xgro18uHVeW=db9Mo-U6vQJTnywHz-=PKZRd-yw@mail.gmail.com>
Subject: Re: Grub 2 Problem with SSD
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.214.169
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
X-List-Received-Date: Mon, 20 Feb 2012 03:49:01 -0000

On Fri, Feb 17, 2012 at 2:41 PM, Gus Zernial <gus_zernial@yahoo.com> wrote:
> I have a Kubuntu 11.10 on an amd64 system with kernel 3.0.0-16-generic. M=
y grub version is 1.99-12ubuntu5. My root and boot directories were on an O=
CZ-AGILITY2 SATA II SSD, and /home was and is on conventional SATA hard dis=
ks. All was well for several months, untile I suddenly started getting Grub=
 error: out of disk, no boot, drops into grub rescue>.

This mailing list is for grub development discussion, not end user
support. Please send your question to help-grub@gnu.org instead. In
short, you have a buggy BIOS and I'll give more details on help-grub.

--=20
Jordan Uggla (Jordan_U on irc.freenode.net)

