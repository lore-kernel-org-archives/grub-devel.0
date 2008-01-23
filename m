Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHiJQ-00017A-9O
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 11:18:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHiJO-00016i-OP
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:18:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHiJN-00016F-6U
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:18:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHiJN-000168-2b
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:18:49 -0500
Received: from nz-out-0506.google.com ([64.233.162.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JHiJN-0007Yu-0G
	for grub-devel@gnu.org; Wed, 23 Jan 2008 11:18:49 -0500
Received: by nz-out-0506.google.com with SMTP id f1so1748157nzc.21
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 08:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=9BY42kHBIxuST2xteMU+Vm5UEEgwnGxHl21dNZNZfvA=;
	b=SgaSZXCGNZp9Q0ty2cHFG9PbgdD1ezEb6Caf0zNCEoYsfZEMBBde20y6WQsERLhWAsdsuXARlFYNCaNm8yScLYUiF3i4h1A7biO92lntq1wJWYRB9lTFDFKh9eU0+NQVKTMBQ2zMSY6vsrgLB2pVgMitjx69r2liZXPvdXLu04w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=iOqo41EzfmfnMLu7ohpetTdyjUeY0/SPCT1UdtgUxzIDbroBnIOGya+Mtxdb7EYlyBZq9iKLQjWfQqUKG98y/EvEHFYnFtf3EEWvr/m7gneu/PDpAwPTPLUtNmxvwLkjmoU+PsnQ3zNvlETGRoJpM1sHumQ605KMYv5EjuHMXUM=
Received: by 10.141.50.17 with SMTP id c17mr6465434rvk.81.1201105123987;
	Wed, 23 Jan 2008 08:18:43 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Wed, 23 Jan 2008 08:18:43 -0800 (PST)
Message-ID: <ca0f59980801230818r7978a084o8c75de8ff6269795@mail.gmail.com>
Date: Thu, 24 Jan 2008 00:18:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <873asoudkm.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980712290105m2565457dx56ce59b5debfeedb@mail.gmail.com>
	<20071230134824.GB21397@thorin> <20080120232435.GB16365@thorin>
	<ca0f59980801212025l719a6f00rff20417ba3022328@mail.gmail.com>
	<20080122135757.GA11484@thorin> <873asoudkm.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] memdisk plus lnxboot extension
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
X-List-Received-Date: Wed, 23 Jan 2008 16:18:51 -0000

On Jan 23, 2008 4:54 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> When is this feature useful?  Can you give an example?  More features
> can mean more bugs, more maintainance work, etc.  If the feature is
> not worthwhile for more than one person, I am not sure if it should be
> included.  Perhaps a better explaination of the problem to solve,
> instead of what the patch does might help here.

the most important usage of external initrd is to overcome the size
limit of core.img.

-- 
Bean


