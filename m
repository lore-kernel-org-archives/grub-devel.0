Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ka9ok-00047t-0E
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 09:51:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ka9oi-00046L-6v
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:51:40 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ka9oc-000439-NY
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:51:38 -0400
Received: from [199.232.76.173] (port=54102 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ka9oc-000436-Gh
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:51:34 -0400
Received: from ti-out-0910.google.com ([209.85.142.184]:47352)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1Ka9oc-0006wH-0K
	for grub-devel@gnu.org; Mon, 01 Sep 2008 09:51:34 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1136353tia.10
	for <grub-devel@gnu.org>; Mon, 01 Sep 2008 06:51:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=nArpR1qrOvswnnw59m4OB/guYk3JVZfRuGhSFhgxFr4=;
	b=YCTYIOaHrH7LycbGap1VnGCHygUHYDhDurjozl79fuwFTyL+DS42MFRwVcmLSiZElA
	WmGADnpCi/4fBdtjIazIuj7G3Hqa+dLyDDly+jLGzR9s+YnJTHUFC1QxcbIh4zMOXY8y
	ORocOKTHiSfW4dAht+027WmfBSuB37qL6OEdI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=aaoy31juB9wE5w3etHD/ahp8C4wDo4Zc0m3epcWeZKTKeKY/Ibv1dMJ45RcY37pE8Q
	x9L7SOWkkwDIe8L4KIYWKWFBXttsPRW1DP5ZTHlE1vnskcEO7fqBA2Hs7e/MYK4jTOzb
	duAhwuI+e58nqnWUAh5hmK8dGpqN69efIDvto=
Received: by 10.110.95.15 with SMTP id s15mr7823777tib.40.1220277089275;
	Mon, 01 Sep 2008 06:51:29 -0700 (PDT)
Received: by 10.110.57.17 with HTTP; Mon, 1 Sep 2008 06:51:29 -0700 (PDT)
Message-ID: <ca0f59980809010651v3cd1029arc8cd5b7755c858b6@mail.gmail.com>
Date: Mon, 1 Sep 2008 21:51:29 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <35394.61651.qm@web31607.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <35394.61651.qm@web31607.mail.mud.yahoo.com>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Windows,grub and grub2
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
X-List-Received-Date: Mon, 01 Sep 2008 13:51:40 -0000

On Mon, Sep 1, 2008 at 9:37 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
>
>
> ----- Original Message ----
> From: Bean <bean123ch@gmail.com>
> To: The development of GRUB 2 <grub-devel@gnu.org>
> Sent: Monday, 1 September, 2008 6:32:28 PM
> Subject: Re: Windows,grub and grub2
>
> On Mon, Sep 1, 2008 at 6:48 PM, Viswesh S <viswesh_vichu@yahoo.com> wrote:
>>
>>
>
> Hi,
>
> I doubt that this is caused by int 13, as grub2 doesn't change it.
> Besides, the boot sector is read properly in grub2, so int 13 should
> be working.
>
> I have thought of another possible reason for this. In grub2, %dh is
> 0, perhaps it should be set to the partition number. Please test if
> the new patch works.
>
> --
> Bean
>
> Hi,
>
>
>
> The index in this case is 0,Hence will it really affect it ?

Hi,

Don't know, just guessing here, some of your test use partition like (hd0,2).

BTW, you can also try to use dd to copy partition boot record to a
file, then chainloader it, see if it works.

-- 
Bean


