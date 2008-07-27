Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KN0Si-0003dG-9k
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KN0Sg-0003dB-Vl
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KN0Sf-0003cz-SK
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:34 -0400
Received: from [199.232.76.173] (port=47528 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KN0Sf-0003cw-O0
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:33 -0400
Received: from mx20.gnu.org ([199.232.41.8]:48691)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1KN0Sf-0001qy-KC
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:33 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KN0Se-0003XF-In
	for grub-devel@gnu.org; Sun, 27 Jul 2008 03:14:32 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1808558tia.10
	for <grub-devel@gnu.org>; Sun, 27 Jul 2008 00:14:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=MHgPmYiANwKpxOZ9/v76B1TYqWim2yL+1mXV5bVLkxI=;
	b=BthWUJ8R+lk32NUxG5+VGnaOypXaHsAQuiJdB6dI/sQmbxnMxMi2YsPpHYC3wA+6/2
	N5w7QtjrbQ7hktILqauiJF5QCZDafFooUN0xeqpXnRnpLlHdE5HNOaDJ3kj+EJruZksZ
	A1nCcy/tZbsdVbaaGCJc8T7fGUaL3HCRFkHRg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=hlKXGoN/vmJcg4MyU2s+789XnN1pGw28wK7v7uNGAqn9MGMIevvoYuDGHE4WdVAknv
	M+CEganuxVHOd4pL28wsXEtBCiA4bD4hen1K8u17R8Q104v+SpQEOMijqaKrtG9FMQM9
	ucg6eo9I8yKsyGU41Eac2ha7JWw9eKyOib2k8=
Received: by 10.110.95.15 with SMTP id s15mr4109277tib.40.1217142869108;
	Sun, 27 Jul 2008 00:14:29 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sun, 27 Jul 2008 00:14:29 -0700 (PDT)
Message-ID: <ca0f59980807270014l39457ea7u3bbf63086002174b@mail.gmail.com>
Date: Sun, 27 Jul 2008 15:14:29 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1217142302.16601.40.camel@ct>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250938k5632157l1ab12a89d1f74bab@mail.gmail.com>
	<20080725205339.GH18149@thorin>
	<ca0f59980807252128i2a479332ia725b04b42acb65b@mail.gmail.com>
	<1217134545.15984.13.camel@ct>
	<ca0f59980807262300s3c29bac3ga7e0a9ecde86edfb@mail.gmail.com>
	<1217142302.16601.40.camel@ct>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] Misc patches for grub2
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
X-List-Received-Date: Sun, 27 Jul 2008 07:14:35 -0000

Hi,

On Sun, Jul 27, 2008 at 3:05 PM, Pavel Roskin <proski@gnu.org> wrote:
>> > IMHO that even worse.  Using a trademarked name like "linux" to run the
>> > trademarked software could be justified.  But using a trademarked name
>> > to replace or emulate the original software is asking for a big trouble.
>> >
>> > Admittedly, I'm not a lawyer, but some people are, and it's better not
>> > to attract their attention.
>>
>> In fact, it doesn't replace bootcamp, it calls the service provided by
>> bootcamp. But anyway, it's not a big deal, I can just keep the name
>> appleloader.
>
> Fine.

I'm sorry, do you mean it's fine to use bootcamp, or keep the name appleloader ?

>
>> BTW, any comment about the other changes ?
>
> Why do we need "crc"?  If there are chances that it will be used for
> security, we should be using SHA-1.

crc is useful in many place. For example, png, jffs2, etc.

-- 
Bean


