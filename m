Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ldpxx-0001ni-BB
	for mharc-grub-devel@gnu.org; Sun, 01 Mar 2009 13:00:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ldpxv-0001kR-Vh
	for grub-devel@gnu.org; Sun, 01 Mar 2009 13:00:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ldpxr-0001ZY-4f
	for grub-devel@gnu.org; Sun, 01 Mar 2009 13:00:39 -0500
Received: from [199.232.76.173] (port=56110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ldpxq-0001Z9-Ru
	for grub-devel@gnu.org; Sun, 01 Mar 2009 13:00:34 -0500
Received: from ti-out-0910.google.com ([209.85.142.190]:52673)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ldpxp-0007F9-Dm
	for grub-devel@gnu.org; Sun, 01 Mar 2009 13:00:34 -0500
Received: by ti-out-0910.google.com with SMTP id j3so2492116tid.10
	for <grub-devel@gnu.org>; Sun, 01 Mar 2009 10:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=sbdipxa1jkONfeVHO5jFPGAqlKDgnKCQut+eSvtx6W0=;
	b=bfEVN4Vf5hoSpmpaftLg6ndu3k1UI8P4+Rc/cTvbydHMzNEEgnfALzvWrs9hD9EZpH
	8QKKIpnrQzfOCHV8Lwde12MkLN6rnNxb4qGaOr7FIygI9ewHLYb9E4EPRZfZrtJOJD5s
	JvMcyQSPVURQQJsjffxtImGxkYkT33QZacjpE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=c+cxclYMvhmENVdwDEGLlKVSUIiLSFCVFMB7QiFrNyDv54mMnHk2GXLyE01jeFYmg2
	iWWU70/QMUJfALCzvWSwjkrky8bJnxm67IYkR7JQBpjL2I3vWu5IdNT2hJIvkt4A7xXe
	HjUJ9gi9l6H+8n7OdUuo/8ihchMnZ0nTCpu6s=
MIME-Version: 1.0
Received: by 10.110.47.17 with SMTP id u17mr7114219tiu.34.1235930431714; Sun, 
	01 Mar 2009 10:00:31 -0800 (PST)
In-Reply-To: <ca0f59980903010411v5482a367v3ac9511172b5171e@mail.gmail.com>
References: <ca0f59980902270452h5cc66b58nae0b7f26c359c1ac@mail.gmail.com>
	<49A80081.2090609@gmail.com>
	<ca0f59980903010411v5482a367v3ac9511172b5171e@mail.gmail.com>
Date: Mon, 2 Mar 2009 02:00:31 +0800
Message-ID: <ca0f59980903011000p4ee70452s95f3b9454ac043a8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Emulate the bios area in efi linux loader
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
X-List-Received-Date: Sun, 01 Mar 2009 18:00:40 -0000

On Sun, Mar 1, 2009 at 8:11 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> This is an update patch, it checks ACPI 1 & 2.

Hi,

I'm getting good test result from the ubuntu forum. With this patch,
it's able to boot 2.6.26-28 686/amd64 linux kernel from 32-bit/64-bit
firmware.

Committed.

-- 
Bean


