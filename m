Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NAmgI-0002pN-GC
	for mharc-grub-devel@gnu.org; Wed, 18 Nov 2009 10:42:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NAmgG-0002lD-GN
	for grub-devel@gnu.org; Wed, 18 Nov 2009 10:42:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NAmgB-0002Yt-Ks
	for grub-devel@gnu.org; Wed, 18 Nov 2009 10:42:51 -0500
Received: from [199.232.76.173] (port=40283 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NAmgB-0002Y5-Bv
	for grub-devel@gnu.org; Wed, 18 Nov 2009 10:42:47 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:39139)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1NAmgB-0004Rm-0M
	for grub-devel@gnu.org; Wed, 18 Nov 2009 10:42:47 -0500
Received: by yxe29 with SMTP id 29so2410167yxe.14
	for <grub-devel@gnu.org>; Wed, 18 Nov 2009 07:42:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:in-reply-to:references:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=IxQ7uEhy487yODokTKlNSE6Ad1DNlJf5b2yJXy5Pqcw=;
	b=yFD3P1k9JhYr9X3jLQdx7UTl0+DyLerKVqoEfeKWbUqmsx+BNkoB1OcYsHqnN+uU7N
	xMtHNY+pVY8WmGpxT61j1Vy/rleHrAQ7AL6mzcQOpL08t3ZqwIjVP6Wj/pflQq8l3N4B
	ETLDtKI9De+b8EuLkAQyTL8K00RHMPygtmNWk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:in-reply-to:references:x-mailer
	:mime-version:content-type:content-transfer-encoding;
	b=D8/A7fYZRXOZoHHTHr2+F1HJK/HQGMgrLymPkaY5v5BlNMn53TCF/Ah8rwI0jaUlJr
	Jm5jTgWDLiGLwMKQpTN6xvcNRk5A/NYutqmDrAfnXS+GS3R5bQS2DnnQE1D8T0GFyYyh
	ezoshX3MUcoRyzTumXt3mgkfyK6hiix3qwe2g=
Received: by 10.101.173.1 with SMTP id a1mr3220677anp.0.1258558965949;
	Wed, 18 Nov 2009 07:42:45 -0800 (PST)
Received: from shiva.selfip.org ([115.187.40.162])
	by mx.google.com with ESMTPS id 8sm53364ywg.4.2009.11.18.07.42.42
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Wed, 18 Nov 2009 07:42:44 -0800 (PST)
Date: Wed, 18 Nov 2009 21:04:42 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20091118210442.5ce8b7a6@shiva.selfip.org>
In-Reply-To: <20091115174946.GA2048@thorin>
References: <20091115174946.GA2048@thorin>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.3; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Any tutorial to configure grub menu interface ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Nov 2009 15:42:52 -0000

On Sun, 15 Nov 2009 18:49:46 +0100
Robert Millan <rmh@aybabtu.com> wrote:

> On Sun, Nov 15, 2009 at 3:16 PM, J. Bakshi <bakshi12@gmail.com> wrote:
> > I just interested to know if the menu system is already there in
> > grub2. My box is debian. Hope in a week I'll get the modification
> > during package up-gradation.
> 
> Vladimir is currently reviewing Colin's work, and we expect that it
> will be merged into GRUB soon.
> 

It is really a great news for grub2 users..

Please continue the good work


