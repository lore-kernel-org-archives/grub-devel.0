Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZO20-0006cd-7S
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZO1w-0006aP-7X
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZO1r-0006Uz-JD
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:39 -0400
Received: from [199.232.76.173] (port=47285 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZO1r-0006Uc-6H
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:35 -0400
Received: from mx20.gnu.org ([199.232.41.8]:59278)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bakshi12@gmail.com>) id 1MZO1q-0002B5-OB
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:34 -0400
Received: from mail-pz0-f199.google.com ([209.85.222.199])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZO1q-0003HJ-2F
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:54:34 -0400
Received: by pzk37 with SMTP id 37so1635582pzk.26
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 04:54:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=ups6XsASsJsW0rXMD923C60s1Q61geJPrXmssDXrRBE=;
	b=x4Lj3r9P+lW9lUlsIUfMk4KxtTW4YvCjgxitnGwgVBlKE+MBIgDrAx2I9julyzb0Ov
	s5KORNn0mBFfL6Dg8vUEEWz0YImL+v3iV9gR2i610WLdqDV5jocaBoKV8vnAKFJ+pDbW
	YhFc5CteFvPmfIQc20SDKPLejy8DwGpCu9nic=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=ZT+2Ay7qoUCEvATgOSDlrGR24DNtrPM7Xl8MGNasMoZgAkEwlCXxXH8E+aFBh/RiBf
	oQ89C6p650oRkKDArfrhNeSKbuDed6cIb9vWinNUWux0npxUP41bWG0sZNtrowhPRS1o
	ZDIwsb8GigeO/tV6c/7V8JJPicRDTdDzMrlY0=
MIME-Version: 1.0
Received: by 10.114.234.4 with SMTP id g4mr1490503wah.70.1249646072361; Fri, 
	07 Aug 2009 04:54:32 -0700 (PDT)
In-Reply-To: <5277f7fa0908070218x778c3695p554785be501e8839@mail.gmail.com>
References: <5277f7fa0908070149p21d177f3r71672c7c5970afbb@mail.gmail.com>
	<1249635408.3592.7.camel@fz.local>
	<5277f7fa0908070218x778c3695p554785be501e8839@mail.gmail.com>
Date: Fri, 7 Aug 2009 17:24:32 +0530
Message-ID: <5277f7fa0908070454s45e1f8d6jf0f57eb15804e5b3@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Three question about grub2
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
X-List-Received-Date: Fri, 07 Aug 2009 11:54:41 -0000

On Fri, Aug 7, 2009 at 2:48 PM, J.Bakshi<bakshi12@gmail.com> wrote:
> On Fri, Aug 7, 2009 at 2:26 PM, Felix Zielcke<fzielcke@z-51.de> wrote:
>> Am Freitag, den 07.08.2009, 14:19 +0530 schrieb J.Bakshi:
>>> Hello list,

[snip......]

>>> 2] In syslinux.cfg we use "TEXT" to display message. How to do the
>>> same in grub2 ?
>>
>> echo command.

> Many many thanks. Now memtest86+ is booting without any problem.
> Thanks for the other tips.
> Wish you a nice time.
>
[snip...../]

Coming back with one more question in mind. ( already searched bot no
luck yet ). "echo" can dispaly message. Is there ( by any luck ) any
command to display message from a file ?

Thanks


