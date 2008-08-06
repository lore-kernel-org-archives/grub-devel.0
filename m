Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQbT3-0004YW-8s
	for mharc-grub-devel@gnu.org; Wed, 06 Aug 2008 01:21:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQbT0-0004YE-9g
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:21:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQbSz-0004Xz-6j
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:21:45 -0400
Received: from [199.232.76.173] (port=50038 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQbSy-0004Xw-OT
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:21:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:30334)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KQbSy-0004R2-ET
	for grub-devel@gnu.org; Wed, 06 Aug 2008 01:21:44 -0400
Received: by ti-out-0910.google.com with SMTP id u5so828237tia.10
	for <grub-devel@gnu.org>; Tue, 05 Aug 2008 22:21:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=V6jZIRGnTLv67UZ26xGoJ54GLyRvcJBrTnZVqnVidr0=;
	b=MqwhPA6oaEKvL4UEVnO64Sv+7SBhbwYP2a4WDnrqcna2GdhcjM8DBIrfbqw0wAQ4fF
	7Pg8AQag5f++tcUJMvkV5rA/AeI0+ljBwMshxXe4YgWGVq77qMdL9RYKzD3KTayGlxE/
	Ovjj9jA9tqVrVQvL5I2bagEAQnhDYIdS2jNwk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=dmywCiz57qGc1CRFcKetin8aloigzgIlPzugNnEptUpgxTjRzxmGaygZOqMOnYYJ84
	M5p+jp4CV25Zd51MFs7OFg97nJ7JLliD7YX+pVfnW6dtrrE1GkaFi8fm2SwXRTUJjLrO
	DQk+F/xXALYwnnRuKvUdZFVlFDnrr1Sb5QtuQ=
Received: by 10.110.70.5 with SMTP id s5mr1994843tia.21.1218000102073;
	Tue, 05 Aug 2008 22:21:42 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Tue, 5 Aug 2008 22:21:42 -0700 (PDT)
Message-ID: <ca0f59980808052221s77a61a2ct19df6d77bdd2f091@mail.gmail.com>
Date: Wed, 6 Aug 2008 13:21:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <16894976.606971217996358418.JavaMail.coremail@bj163app93.163.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4898D7E5.2B9E34.12415@m12-73.163.com>
	<16894976.606971217996358418.JavaMail.coremail@bj163app93.163.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: `initrd' grub2's mods or not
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
X-List-Received-Date: Wed, 06 Aug 2008 05:21:46 -0000

On Wed, Aug 6, 2008 at 12:19 PM, Albert <f22_storm@163.com> wrote:
> hi all,
>
>     i have an idea about loading grub2' file (.mod, fonts, images) from
> disk: since core.img is the kernel why not make related stuffs into a
> 'initrd' file? the reason is, so many files will be loaded from media, we
> may need more time to do this from a cd/dvd.
>
>     is there any possible?

Hi,

This function is already in grub2, it's called memdisk. The basic idea
is that you can pack all the files you want into a archive file such
as cpio or tar, then embed it in core.img. After startup, the files
can be accessed with the (memdisk) device.

-- 
Bean


