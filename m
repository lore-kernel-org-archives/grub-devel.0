Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ic90C-0003vp-3Q
	for mharc-grub-devel@gnu.org; Sun, 30 Sep 2007 20:19:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ic90A-0003vh-V2
	for grub-devel@gnu.org; Sun, 30 Sep 2007 20:19:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ic909-0003vR-DS
	for grub-devel@gnu.org; Sun, 30 Sep 2007 20:19:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ic909-0003vO-67
	for grub-devel@gnu.org; Sun, 30 Sep 2007 20:19:09 -0400
Received: from fk-out-0910.google.com ([209.85.128.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1Ic908-0001Ch-KD
	for grub-devel@gnu.org; Sun, 30 Sep 2007 20:19:09 -0400
Received: by fk-out-0910.google.com with SMTP id 19so4880194fkr
	for <grub-devel@gnu.org>; Sun, 30 Sep 2007 17:18:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=P26L1CohI4VdoXsIGWw3c+gyaElqrJZS/Aeh69a//i0=;
	b=h7VZoAzO6t/sHKeKlYZkF1NOF4QJxsyqFRbLf9mTMsCTI+MvMRA118zsUgT6VSMeaSMw9QJnyxlPcyV2TORxnPDAnaLE7iz4Rsi6vFr8/YjYIILmeyARUSe7UMi8V+760ulWkko97jxTXxKkLAK5InvsaXbw4tlL5GnEIG5DO7E=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=BEe52v27CVayRs/fhRcAQaEd68CyRtqqp+KueMb9W5lstc8voBlqXxnFpRl8sQJe6co+5pp7Cp9XRM7at0uhfboknuUAgqkcGknEzmI/+4Nu60rxuKD7QFMW7f8aH5VX+P5rOSg0q45ZB1Wx67zWmYUyVNq67y+NFkNexMiwT9w=
Received: by 10.82.178.11 with SMTP id a11mr3743006buf.1191197935681;
	Sun, 30 Sep 2007 17:18:55 -0700 (PDT)
Received: by 10.82.182.8 with HTTP; Sun, 30 Sep 2007 17:18:50 -0700 (PDT)
Message-ID: <9f50a7a00709301718w32c8adbev82dc808aea7e75b9@mail.gmail.com>
Date: Sun, 30 Sep 2007 19:18:50 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070930205815.a66835e2.dn.tlp@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070930205815.a66835e2.dn.tlp@gmx.net>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: GRUB2 Multiboot and 64bit OSes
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
X-List-Received-Date: Mon, 01 Oct 2007 00:19:11 -0000

Yes the OS should switch the processor into long mode. You will need
to add this logic to the kernel that you are writing (I'm assuming
that you are, as this logic is already in Linux or FreeBSD).


On 9/30/07, Simon Peter <dn.tlp@gmx.net> wrote:
> Hi,
>
> is it true that GRUB2 multiboot, while supporting ELF64 images, does
> not switch to long mode on its own, before booting the kernel image?
>
> Thanks,
> Simon
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


