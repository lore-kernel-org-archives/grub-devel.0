Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8sbn-0003Pu-BN
	for mharc-grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8sbl-0003Pf-J3
	for grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8sbj-0003PT-Sp
	for grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:33 -0400
Received: from [199.232.76.173] (port=58402 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8sbj-0003PQ-PQ
	for grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:31 -0400
Received: from mx20.gnu.org ([199.232.41.8]:8216)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bean123ch@gmail.com>) id 1K8sbi-0001wB-SL
	for grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:31 -0400
Received: from ti-out-0910.google.com ([209.85.142.187])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K8sbf-0007Us-MQ
	for grub-devel@gnu.org; Wed, 18 Jun 2008 04:01:28 -0400
Received: by ti-out-0910.google.com with SMTP id u5so83622tia.10
	for <grub-devel@gnu.org>; Wed, 18 Jun 2008 01:01:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=YxDk2xhzPDd4byzWgE5NAJpxotDppY2G8qWZBcAlL1E=;
	b=ssecW4a6Ef2RhKChYq+q415pGY4S+V7guvwbsjJ63kkAD66IgG5OWNbYr9D/gJ5/W4
	XxjILRQcV/SYDOJNZY5teh/XOmQp+EfZhMMglF2iiur26dznw4MDJldErTBFydO3WR1Q
	aj7ejpEL9foe/F7dy1EH+gQ+hwHbYpSGlU6S8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=lQDXkl70g17rylt6yNc+yO5WHz12G6MdXT9KZZMbkWxe61EwcYTfQlA3Fg1K6SRhyD
	iloD1nGUysKFXjeHNs1EPC/fq9JHiq/0yzie27y3dOSY85LtIM6d9a1M5DUI0LCRwlvL
	khiUd9S7sB7VFMQQI8EFl+YhD/mIe+7FtxAhg=
Received: by 10.110.92.8 with SMTP id p8mr211676tib.9.1213776080638;
	Wed, 18 Jun 2008 01:01:20 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 18 Jun 2008 01:01:20 -0700 (PDT)
Message-ID: <ca0f59980806180101r35b600a9na1b2abed581848df@mail.gmail.com>
Date: Wed, 18 Jun 2008 16:01:20 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1213774615.21026.18.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080615174819.GA3506@thorin>
	<ca0f59980806162006ocace82cw47f264945d56bc22@mail.gmail.com>
	<1213713543.6330.24.camel@localhost>
	<ca0f59980806170752i1a809977qf0053f112ec4e780@mail.gmail.com>
	<1213723385.6330.35.camel@localhost>
	<ca0f59980806171035j60abc0cesd5be7f44a765542f@mail.gmail.com>
	<1213758847.6330.59.camel@localhost> <1213760967.2940.8.camel@rd>
	<ca0f59980806172355r7baa70cbk606c91d4810b4302@mail.gmail.com>
	<1213774615.21026.18.camel@rd>
X-detected-kernel: by mx20.gnu.org: Linux 2.6 (newer, 2)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [RFC] split floppy support off biosdisk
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
X-List-Received-Date: Wed, 18 Jun 2008 08:01:33 -0000

On Wed, Jun 18, 2008 at 3:36 PM, Pavel Roskin <proski@gnu.org> wrote:
> If I run string on the image to be compressed, I see all function names,
> such as grub_biosdisk_get_diskinfo_int13_extensions.  I don't see why we
> need function names there.  Function names starting with "grub_" take
> 4590 bytes.  It looks like we have some reserves for slimming down the
> core.

Those symbols are used in the dynamic loading of modules. The module
is basically object file, it can have unresolved symbols. grub looks
up the symbol table to find the address when the module is loaded.

-- 
Bean


