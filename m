Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KKDga-00074L-Fo
	for mharc-grub-devel@gnu.org; Sat, 19 Jul 2008 10:45:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KKDgY-00074D-Rn
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:45:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KKDgW-000741-Eb
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:45:21 -0400
Received: from [199.232.76.173] (port=52023 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KKDgW-00073y-AC
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:45:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:4471)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KKDgW-0006ov-Dp
	for grub-devel@gnu.org; Sat, 19 Jul 2008 10:45:20 -0400
Received: by ti-out-0910.google.com with SMTP id u5so471494tia.10
	for <grub-devel@gnu.org>; Sat, 19 Jul 2008 07:45:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=ISTxxCulZP67+kPAPkhU00tjD5F15c8uqjL976tZLiI=;
	b=gs2HLYHKwhkEX44XmIMumlAPGCDDsupEdmwZIEnW/lVWjgnE3QfLBpxYc6+xbiJ44Q
	lBCvHDNOEHPDycpdVAnugW8/MXNP8oyY3ofy5s2WdlNNOMRsD+cAJlvLkSUohf/K+dzo
	Yufc6Pmi+LSazJ5+gjH3UfwxK9o5xc7j9RT30=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=hESGLbptvUX11YjCQbvwA1975LhpcaTAIR6CuFPdyO46t+TXYXd8qbTCBINAjGDeS3
	iylLsbWBL1orlljyWUfqJeUZqDRkrVMTBAOs1WLNibl5VqRIqhaUzVrZ71YWIUH4HnRe
	Aj+ixT8c/ke0/4Ea2XBwCQK0xpSbxS/Kp5mGg=
Received: by 10.110.15.9 with SMTP id 9mr1481100tio.44.1216478716333;
	Sat, 19 Jul 2008 07:45:16 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 19 Jul 2008 07:45:16 -0700 (PDT)
Message-ID: <ca0f59980807190745i63757d17re833f67e783b5e87@mail.gmail.com>
Date: Sat, 19 Jul 2008 22:45:16 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080719142950.GB23778@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
	<87d4lu6cc8.fsf@xs4all.nl>
	<ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
	<87wsk24ww3.fsf@xs4all.nl>
	<ca0f59980807162023j2ec3b8d3v19fda94502cf0c6a@mail.gmail.com>
	<20080719142950.GB23778@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Sat, 19 Jul 2008 14:45:23 -0000

On Sat, Jul 19, 2008 at 10:29 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Thu, Jul 17, 2008 at 11:23:10AM +0800, Bean wrote:
>>
>> Hi,
>>
>> If no one objects, I'd commit this soon.
>
> Did you test in the situations:
>
>  - core.img is load by grub legacy
>  - core.img is load by grub legacy with apple keyboard patch
>    (e.g. the version in debian)
>  - core.img is load by grub 2

Hi,

Loading core.img should be ok. core.img is multiboot kernel, it don't
leave protected mode. Only chainloader command would try to disable
a20.

-- 
Bean


