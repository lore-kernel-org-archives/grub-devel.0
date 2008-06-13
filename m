Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K766d-0003f8-GQ
	for mharc-grub-devel@gnu.org; Fri, 13 Jun 2008 06:02:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K766c-0003ez-3l
	for grub-devel@gnu.org; Fri, 13 Jun 2008 06:02:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K766Y-0003dz-8q
	for grub-devel@gnu.org; Fri, 13 Jun 2008 06:02:01 -0400
Received: from [199.232.76.173] (port=34085 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K766X-0003dq-KL
	for grub-devel@gnu.org; Fri, 13 Jun 2008 06:01:57 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:52096)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K766X-0005Ch-4T
	for grub-devel@gnu.org; Fri, 13 Jun 2008 06:01:57 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1231298tia.10
	for <grub-devel@gnu.org>; Fri, 13 Jun 2008 03:01:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=wPMn+LKf+FtvSx+MsGRXHo/GpaAODLGu7Dph9Oy6pCA=;
	b=hBSQQxeVSLsH2pQUJ7gVh7xNCFr8qJUKfY23MqMLC9eusGolXck9iWHKV7e8URIKJb
	H816mkIFSmuL+0qFpxIxMUdHbBuYPoyxfCKK/WYo4bsm7yb7p6cf4k8UHRWztpVJYWu9
	aHd3hRMPNett9ycOhcXNVdH8G9rKSQzi4Ekj8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=j2qFZdZCfjF3YUMdZ7Foy7ggwL6zZonuInfJr1cAUDt+XAQoMU96jrCWS5c9HHTyyI
	LUniQp9ALrBnZJEbM9Op5Ey3ZNDrCsK1Fe3+FR/6eUtf5pWg8R+1gBMv0glg+tDCmPRy
	4aL+6rhAZcIf7EEc/yTGJoHObUGCqQJx0809w=
Received: by 10.110.3.15 with SMTP id 15mr1579744tic.15.1213351310444;
	Fri, 13 Jun 2008 03:01:50 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 13 Jun 2008 03:01:49 -0700 (PDT)
Message-ID: <ca0f59980806130301s56702173m9873c22d0d2f1c0a@mail.gmail.com>
Date: Fri, 13 Jun 2008 18:01:49 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980806130205g1d54b349o5e110ba6ab57bb13@mail.gmail.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Some concern about the journal support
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
X-List-Received-Date: Fri, 13 Jun 2008 10:02:02 -0000

On Fri, Jun 13, 2008 at 5:05 PM, Bean <bean123ch@gmail.com> wrote:
> Hi,
>
> I think we need to disable journal sometimes. Tools like grub-setup
> and grub-install is run in an active system, that means sectors could
> easily end up in the journal. However, journal is a temperately
> buffer, space can be reused after a while. In this case, we should
> bypass the journal and access the underlying file system directly.
> Perhaps we can use a variable like no_journal to control the journal
> support, any suggestions ?

More thoughts about this issue. I think the problem is in the
read_hook. If we're just reading, it make no difference whether it's
from journal or real location, however, if the read_hook is not empty,
we also need to pass the sector location to upper layer. Perhaps we
can disable journal when the read hook is not null ?

-- 
Bean


