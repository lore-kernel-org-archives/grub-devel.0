Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEqJg-0004bc-AZ
	for mharc-grub-devel@gnu.org; Fri, 04 Jul 2008 14:47:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEqJe-0004Zf-D8
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:47:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEqJc-0004Xz-UJ
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:47:30 -0400
Received: from [199.232.76.173] (port=51744 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEqJc-0004Xs-QU
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:47:28 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:11202)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KEqJc-0000f7-ID
	for grub-devel@gnu.org; Fri, 04 Jul 2008 14:47:28 -0400
Received: by ti-out-0910.google.com with SMTP id u5so124294tia.10
	for <grub-devel@gnu.org>; Fri, 04 Jul 2008 11:47:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=RoVYUaqrBiZkYhciLUP/RV83YKl8s07GHEgpKHGO8GQ=;
	b=xeKFPWiWy0R0vqiYnGA/SrUO5ymhylOcOnnOYes0d7absBkrxJxwaRiFYvwAwyOHYC
	kVKYP3w9+LUO/ogYpDepVPcAN30DVmsLKOqg40uXxwpNmRWlQ1SH73SONfHpTuHRVrRb
	twBPF48aNp/0fNTO/5cN3v6wpzmQyGbuOe2c8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=p6fYge/c9jzQV4zmmCp5sssvMEH4H8heU5M0S3oM63cQKkPUHXc3KZ6DQr0IarLzdk
	gf1xl8LIpD7nxiYpwhN20ZgdeAFpX1y/QgLaNjJKCqfd+emUyjbzj/ec1olK85Q2yKEm
	E+cKchNv7MnRvC22mpseODLV8QejT0mjUR+tE=
Received: by 10.110.95.15 with SMTP id s15mr385110tib.45.1215197245172;
	Fri, 04 Jul 2008 11:47:25 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 4 Jul 2008 11:47:25 -0700 (PDT)
Message-ID: <ca0f59980807041147u645e60c3ia178ff144365b7f0@mail.gmail.com>
Date: Sat, 5 Jul 2008 02:47:25 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080704183902.GA32625@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807041059u7fc01857tc225ab1bbd0df5e1@mail.gmail.com>
	<20080704183902.GA32625@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] ext4 extent support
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
X-List-Received-Date: Fri, 04 Jul 2008 18:47:30 -0000

On Sat, Jul 5, 2008 at 2:39 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jul 05, 2008 at 01:59:56AM +0800, Bean wrote:
>> Hi,
>>
>> This patch add support for extents in ext4.
>
> Nice..  how big is the size increase?  I wonder if it would make sense to
> to split it in a separate module using a hook or a build system hack.
>
> Or maybe this is overkill..

Hi,

There is not much code, I think it's not necessary to split it.

-- 
Bean


