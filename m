Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4ZFt-0006zP-4b
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 06:33:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4ZFr-0006xp-8O
	for grub-devel@gnu.org; Fri, 06 Jun 2008 06:33:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4ZFp-0006we-G7
	for grub-devel@gnu.org; Fri, 06 Jun 2008 06:33:06 -0400
Received: from [199.232.76.173] (port=38624 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4ZFp-0006wO-9e
	for grub-devel@gnu.org; Fri, 06 Jun 2008 06:33:05 -0400
Received: from ti-out-0910.google.com ([209.85.142.190]:7120)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4ZFo-0008KG-Vg
	for grub-devel@gnu.org; Fri, 06 Jun 2008 06:33:05 -0400
Received: by ti-out-0910.google.com with SMTP id u5so329915tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 03:33:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=BnAzbNrOLz4ql8I6r7rmisdHKcre6HOHPjhiF23QBGg=;
	b=aBQMxhw+5BePyBlUCGNLljdJdJe78BGeAvFGMHz7sPO08P6Qh+zyvk+XN+IPa0ioaW
	ww+JtXURAVj76NbnmDNe4/ICu/WlXOywxk1PX9dd3ARNKyBjKZeeY49d/vK5dw3+yUYJ
	6iZsl01MncTzjG+z0U48NsgX6YBTqXqjACeZY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=c8C/MulmBmhckyoRKMbQAXNfXmuuzWB7NiWUATkjZtLJbFz9iDOAtY+zp5bveiaOtI
	J3+yq/9X92CTjczs2qEczw3uoC+Gy+iqLYdEdxk+36ynazxB6RGWCpTbTay2kHhuga1k
	f4/PpDS1tO6FXtXQ+bv1RknkGlFDDPZ+CwSHQ=
Received: by 10.110.92.8 with SMTP id p8mr647862tib.25.1212748383070;
	Fri, 06 Jun 2008 03:33:03 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 03:33:03 -0700 (PDT)
Message-ID: <ca0f59980806060333u2bcf27c7v67880e3b40536745@mail.gmail.com>
Date: Fri, 6 Jun 2008 18:33:03 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4849074F.7010308@gup.uni-linz.ac.at>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4848F5C6.1060706@gup.uni-linz.ac.at>
	<ca0f59980806060156m4f994907ge632d63b5213570b@mail.gmail.com>
	<4848FD8B.4040902@gup.uni-linz.ac.at>
	<ca0f59980806060212k73c4dd15s58b6b7ace6d1e796@mail.gmail.com>
	<4849074F.7010308@gup.uni-linz.ac.at>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Grub-2 Multiboot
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
X-List-Received-Date: Fri, 06 Jun 2008 10:33:07 -0000

On Fri, Jun 6, 2008 at 5:45 PM, Christian Schaubschlaeger
<cs@gup.uni-linz.ac.at> wrote:
>
>> It's an a.out format multiboot kernel, you should be able to load it in grub2.
>
> Is it really a.out?
>
>> file core.img
> core.img: data
>> objdump -D core.img
> objdump: core.img: File format not recognized

It's not really an a.out file, but it contains section information in
the multiboot header that allows it to to be loadded successfully.
Normally, this feature is used to load a.out file in a platform
independent way, as the a.out header is not quite reliable. In the
case of core.img, there is no a.out header at all, but the section
information is inside the multiboot header.

-- 
Bean


