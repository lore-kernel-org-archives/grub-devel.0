Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1INGJk-0004vr-Kt
	for mharc-grub-devel@gnu.org; Mon, 20 Aug 2007 19:05:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1INGJi-0004t4-Az
	for grub-devel@gnu.org; Mon, 20 Aug 2007 19:05:50 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1INGJg-0004qO-Th
	for grub-devel@gnu.org; Mon, 20 Aug 2007 19:05:50 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1INGJg-0004q3-Ko
	for grub-devel@gnu.org; Mon, 20 Aug 2007 19:05:48 -0400
Received: from nf-out-0910.google.com ([64.233.182.184])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1INGJe-0005Wn-K8
	for grub-devel@gnu.org; Mon, 20 Aug 2007 19:05:46 -0400
Received: by nf-out-0910.google.com with SMTP id f5so810265nfh
	for <grub-devel@gnu.org>; Mon, 20 Aug 2007 16:05:45 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=Ze03GKt9WuHNFs0yhJrQPegagKc50DGHrox5aHgTMCXnDZaFq4vBYL45qWxjQdAg9F3ZEjVNIg0IpPv+p9TkUuCqM8DOu9jGIb7SWXXF3s686GQYwcjvHxyfEqXWSTLRgfsgCMWE7WyNypD3mqsnsyUPR7b05HrOqYFS5T8JCxM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:cc:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=g7dum/Ut1kkSPs/9BfMbWyesWnOxFnBHU6Gbkyq6JhaTFzKFgH4AG85mM2X8AR8Sc4OfwVWotMuwO6myksmNE1xgLaHTKmWvIC+oAFesu9TFaE8YeLNZZcQKUCsbBLdMjFFGcM8eoEO6zbrhJGFXvyIVUQS2fcWVslqgDNpEheQ=
Received: by 10.86.74.15 with SMTP id w15mr4890926fga.1187651144800;
	Mon, 20 Aug 2007 16:05:44 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Mon, 20 Aug 2007 16:05:44 -0700 (PDT)
Message-ID: <8c0c43de0708201605l15afa112o880cd0b4b9d1592d@mail.gmail.com>
Date: Mon, 20 Aug 2007 19:05:44 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070820144517.GA950@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
	<8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
	<20070820144517.GA950@aragorn>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Cc: patrick@georgi-clan.de
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Mon, 20 Aug 2007 23:05:50 -0000

On 20/08/07, Robert Millan <rmh@aybabtu.com> wrote:
> I heard from Patrick Georgi on IRC (CCed) that he already has an ATAPI
> implementation for GRUB as part of his LinuxBIOS work.  Maybe you should
> coordinate with him so that the code can be shared with pc/bios targets.

Awesome, perhaps we'll be able to get it going after Summer of Code is
finished and all is integrated in the CVS, or if Patrick can post a
patch that'd work too.

Thanks!


-- 
Alex Roman <alex.roman@gmail.com>


