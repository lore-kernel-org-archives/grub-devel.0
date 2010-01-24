Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZBuF-0001aI-Ma
	for mharc-grub-devel@gnu.org; Sun, 24 Jan 2010 18:30:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZBuD-0001YP-7w
	for grub-devel@gnu.org; Sun, 24 Jan 2010 18:30:09 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZBu8-0001WW-6F
	for grub-devel@gnu.org; Sun, 24 Jan 2010 18:30:08 -0500
Received: from [199.232.76.173] (port=34193 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZBu8-0001WT-0v
	for grub-devel@gnu.org; Sun, 24 Jan 2010 18:30:04 -0500
Received: from mail-fx0-f215.google.com ([209.85.220.215]:56435)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1NZBu7-0004JK-LK
	for grub-devel@gnu.org; Sun, 24 Jan 2010 18:30:03 -0500
Received: by fxm7 with SMTP id 7so1292453fxm.8
	for <grub-devel@gnu.org>; Sun, 24 Jan 2010 15:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:from:date:x-google-sender-auth:message-id:subject:to
	:content-type:content-transfer-encoding;
	bh=8VXLpns3fObCmzhCNi4P7YP2uuYgRNB/yY2KlCCzc20=;
	b=m7Q98dAoAwQRJuYkloHXfy3nksNsoqNGluSBYu8+erXE4aXdadt8mBj0BbvRs1FeYH
	V3nALtjztMTYf7ksnAgq7/48EhW/lciLZgz6p9WRVTl/L14vJjAB1VPqWz9yduzZotf8
	LqBShaoVBnm0KPJI8w/GyoksoHWZJTrbWPLF8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:from:date
	:x-google-sender-auth:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=tY/p7FPIu5Rb+0TmPy93RkqKfjqBfD24E3ltbo9ZeEfprIvMPt9EO5UyE9U2RyHl5t
	X3yrH8A0WmViKHaGbQqFqkwZoCTf8Qq/3MSmrwSSrI12RNQD2OQ1NXQ+b+l9kVK0O0cW
	MMVrGj2CKtW1QmeDRb8LHs/HigpxdTj3kJn2I=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.239.189.68 with SMTP id s4mr672393hbh.188.1264375801134; Sun, 
	24 Jan 2010 15:30:01 -0800 (PST)
In-Reply-To: <4B5CB61A.4080705@gmail.com>
References: <4B4F305D.3080200@gmail.com>
	<a5d587fb1001200343h7acabd82y77aaba4cb801dc87@mail.gmail.com> 
	<20100124190228.GA8204@thorin> <4B5CB61A.4080705@gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
Date: Mon, 25 Jan 2010 00:29:41 +0100
X-Google-Sender-Auth: b4da13fa47f0e8ff
Message-ID: <a5d587fb1001241529j2f467d78u876e34b2cb32617f@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Multiboot video support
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
X-List-Received-Date: Sun, 24 Jan 2010 23:30:10 -0000

2010/1/24 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Robert Millan wrote:
>> On Wed, Jan 20, 2010 at 12:43:38PM +0100, Michal Suchanek wrote:
>>
>>> Shouldn't the structure also include the framebuffer orientation?
>>>
>>> If framebuffer transform support is included in grub it would be good
>>> to pass the orientation the user specified for grub graphics output to
>>> the OS so that the OS console output is displayed the same way
>>> automatically.
>>>
>>
>> Makes sense. =C2=A0Can you draft a proposal?
>>
>>
> There is a big difference between orientation and the rest of fields:
> orientation is configuration variable whereas other fields are a
> hardware information. We need to draw aline of what we want and what we
> don't want to pass, otherwise, we may end up passing font, background
> images and even logos.
>

Unlike font, background image or logos the orientation of the screen
is hardware property. Unfortunately, few screens allow determining
this property in software so you have to rely on user input in most
cases.

Have you looked at the patch?

The framebuffer transform is represented as a bit field which could be
added to the mode flags.

I am not sure if that is the best approach, though. OSes might refuse
modes with unknown flags and this is not really mode specific so
perhaps separate flags would be better.

Thanks

Michal


