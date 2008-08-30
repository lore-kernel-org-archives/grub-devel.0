Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZSH3-0008P6-Es
	for mharc-grub-devel@gnu.org; Sat, 30 Aug 2008 11:22:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZSH1-0008Oq-DT
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:21:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZSH1-0008Oa-0T
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:21:59 -0400
Received: from [199.232.76.173] (port=34428 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZSH0-0008OT-Rv
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:21:58 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:64958)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KZSH0-0007HE-HT
	for grub-devel@gnu.org; Sat, 30 Aug 2008 11:21:58 -0400
Received: by ti-out-0910.google.com with SMTP id u5so741244tia.10
	for <grub-devel@gnu.org>; Sat, 30 Aug 2008 08:21:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=+itv/bAncfKWAC2ZW+CWgVe5CmB9+B9PS8joGQzWSHw=;
	b=w8QpYUQWfOY5o1Q8URXaICiwyTjD5lL59/IK6JI6hDdUkkOAEUm1u/HQfRHFf9Dy7B
	9dycba8xtEATh/72WjpAJkKiMSgwaCBFigC/kysir8U1/vA4KwshVFXj5ovtNYkOKwdO
	C0v3bZ91wufUdUDWM4GbAIoKr/mRqDcCPADL4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=OWBAjcxswRz3f8MqU/plIf7ggl+BpDZ2jbOioS5T30Okz9f6LZIBuppb8sQWOofv9F
	dhGp6aqT1to41e9V9uCgpaQYne4fSxsJcbaSrfL7GnlzgUr45irHMRsWOGBofwjsItrK
	gSHkyWGwRgDClLeXMQa/YoSy7DRIhJ9c9c4A0=
Received: by 10.110.15.19 with SMTP id 19mr4806663tio.59.1220109716698;
	Sat, 30 Aug 2008 08:21:56 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Sat, 30 Aug 2008 08:21:56 -0700 (PDT)
Message-ID: <ca0f59980808300821y2698628ci42453e978e410205@mail.gmail.com>
Date: Sat, 30 Aug 2008 23:21:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48B96129.4060102@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <577426.34688.qm@web31601.mail.mud.yahoo.com>
	<ca0f59980808292130le8cf6b2r96c4a4cd16ae4953@mail.gmail.com>
	<48B96129.4060102@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Sat, 30 Aug 2008 15:21:59 -0000

On Sat, Aug 30, 2008 at 11:03 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wr=
ote:
> Bean wrote:
>> I thinks it's caused by partition entry pointer %esi which isn't
>> correct in grub2, please see if this patch fixes the problem.
>
> Shouldn't chainloader be a bit generic and not to expect partition table
> to be DOS style?
>
> At least your patch seems to assume that.

Hi,

This patch is a quick fix to see if this is indeed the cause of
problem, we can make it more generic later. Besides, I believe this
information is only used by MS$, which assumes pc partition table
anyway.

--=20
Bean


