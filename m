Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KM2F2-0006pw-5z
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 10:56:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KM2F0-0006p0-Tf
	for grub-devel@gnu.org; Thu, 24 Jul 2008 10:56:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KM2Ey-0006nx-Md
	for grub-devel@gnu.org; Thu, 24 Jul 2008 10:56:25 -0400
Received: from [199.232.76.173] (port=60350 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KM2Ey-0006nu-Cn
	for grub-devel@gnu.org; Thu, 24 Jul 2008 10:56:24 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:15876)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KM2Ey-0003pQ-5O
	for grub-devel@gnu.org; Thu, 24 Jul 2008 10:56:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1321673tia.10
	for <grub-devel@gnu.org>; Thu, 24 Jul 2008 07:56:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=8vaBgSQFleoq1XbVzus78v9jgAlkKxIZ3JwzvRNV7aE=;
	b=U2M+ARtZmsZIy0m+9vzJtpQ073ai1ULwmUcwtVLdys7bH2OBTS0VO7tVefuNvPhVyy
	IXfYWFw1TPcA879qP2xQ0h6N6HiQoIwMTnDkzX6HGy4Wi+Z3WA3Wsfgri6YloqSMNQkD
	+IZRnEKcyG6Vqcx9xsUbwgRj/h5c8bE+ti6nU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=MFFE2932YxrMj1Ldiwvd2Bch+V9/KTPk4er7Zb+/qI3jrsmTWGu5cmawLAdEpsKd8N
	Pd+Qez4F+XaBwjgS8gutlLhp5zVD8yFbiWV9o5ruT1GzATQPYsgmCRN9R+rIebQXmE9K
	DrlREUCvjIjvG8QDWZM33ItHdTAwwvKbXqTVY=
Received: by 10.110.69.5 with SMTP id r5mr367370tia.17.1216911381971;
	Thu, 24 Jul 2008 07:56:21 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 24 Jul 2008 07:56:21 -0700 (PDT)
Message-ID: <ca0f59980807240756r2626a2caiefc9f25ae167fff0@mail.gmail.com>
Date: Thu, 24 Jul 2008 22:56:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <488813E2.7060700@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807221456h20516aacv8afe1253be39ba98@mail.gmail.com>
	<4886599E.7070506@t-online.de>
	<ca0f59980807222254h7c911a5ejb4b46799b176760d@mail.gmail.com>
	<ca0f59980807231328v6548a36an94452e5e6eed344c@mail.gmail.com>
	<48879EFE.80900@t-online.de> <4887AFB5.7020508@t-online.de>
	<ca0f59980807232039s40ff4859w1a8fe317ae0d9438@mail.gmail.com>
	<488813E2.7060700@t-online.de>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] New tool to convert pe image to elf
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
X-List-Received-Date: Thu, 24 Jul 2008 14:56:27 -0000

On Thu, Jul 24, 2008 at 1:32 PM, Christian Franke
<Christian.Franke@t-online.de> wrote:
> Bean wrote:
>>>
>>> ...
>>> Another real world test (grub-install on an USB flash drive and boot)
>>> works.
>>>
>>> Patch is IMO good to go.
>>>
>>>
>>> Then only the fix for
>>> update-grub-lib:make_system_path_relative_to_its_root() remains for OOTB
>>> Cygwin support.
>>>
>>
>> Hi,
>>
>> Oh nice. Here is a new patch with small adjustment to grub-pe2elf,
>> which makes handling a little simpler. Please check if it breaks
>> anything.

Hi,

Committed.

-- 
Bean


