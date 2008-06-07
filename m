Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4tvb-00028E-Cg
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 04:37:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4tvV-00026s-Do
	for grub-devel@gnu.org; Sat, 07 Jun 2008 04:37:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4tvS-000260-EL
	for grub-devel@gnu.org; Sat, 07 Jun 2008 04:37:27 -0400
Received: from [199.232.76.173] (port=38174 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4tvQ-00025o-Jf
	for grub-devel@gnu.org; Sat, 07 Jun 2008 04:37:25 -0400
Received: from ti-out-0910.google.com ([209.85.142.188]:56602)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4tvQ-0003Nm-62
	for grub-devel@gnu.org; Sat, 07 Jun 2008 04:37:24 -0400
Received: by ti-out-0910.google.com with SMTP id u5so416190tia.10
	for <grub-devel@gnu.org>; Sat, 07 Jun 2008 01:37:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=EMVHs9uJo4i2yHeVC9jSsHycqxPBrK4RBDtYBWZQZxM=;
	b=eeHJ27ZFLtCbQYwDEiu0Fen4BQis0XfAbR2WyJe+rydUbrLkun/JFloN8h03wSp1lY
	3bnmd/l4owEuf6JMVmQlo07yA4JCpyRZOeugnxEfiAoPdvlIIFDLDsxoBf9WXrsrkLk2
	38L7g6YcoJvjKjOGbBNDWTtjUf2tEfAP7gDn8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=E5Hp52n1m6G8R8b3dfNUmu75PFWHXFG2LVAg/Ik8mesrnNps8NObFfL0Kli9cZkDJT
	ai+Ox91keLKBiDMaIEEpzzv5xDiB8J4G7426bu5UCtQMEWcMGwwAwX/s4Q+leXEtHp6i
	kJjV0CYfXUGel2+ZuH5ZnshrYUq98W0q/60VM=
Received: by 10.110.8.5 with SMTP id 5mr230525tih.3.1212827842150;
	Sat, 07 Jun 2008 01:37:22 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Sat, 7 Jun 2008 01:37:21 -0700 (PDT)
Message-ID: <ca0f59980806070137v7b2bca36hda97b66a670dda8e@mail.gmail.com>
Date: Sat, 7 Jun 2008 16:37:21 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1212792832.1893.17.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080604233536.GA21711@thorin> <20080606155649.GA13255@thorin>
	<1212792832.1893.17.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] biosdisk / open_device() messing up offsets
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
X-List-Received-Date: Sat, 07 Jun 2008 08:37:30 -0000

On Sat, Jun 7, 2008 at 6:53 AM, Pavel Roskin <proski@gnu.org> wrote:
>
> It may be something else.  It was an unclean reboot after a panic for
> unrelated reasons, so the hanging problem may be an issue with ext3.
> Anyway, extreme caution is required with the current code!

btw, any chance your cpu is big endian ? The code might have portable
issue in big endian machine.

-- 
Bean


