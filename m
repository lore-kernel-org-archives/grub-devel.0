Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRyyg-0006b6-SQ
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 19:03:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRyyf-0006Wp-9M
	for grub-devel@gnu.org; Thu, 15 Mar 2007 19:03:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRyyd-0006SW-Iz
	for grub-devel@gnu.org; Thu, 15 Mar 2007 19:03:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRyyd-0006S6-9y
	for grub-devel@gnu.org; Thu, 15 Mar 2007 18:03:19 -0500
Received: from wx-out-0506.google.com ([66.249.82.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gregg.drwho8@gmail.com>) id 1HRyxZ-00022V-RT
	for grub-devel@gnu.org; Thu, 15 Mar 2007 19:02:14 -0400
Received: by wx-out-0506.google.com with SMTP id s17so373401wxc
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 16:02:10 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=YWQmQEZoEP97yRew4sK32R8Nkf2NLi5fgUNfaS1vTNGHkevLgpKMgcvVdzOU9H++0VL0BH6qZVapuXkYpmpr/8qhssUYihKwyR8/Ry2eEQuYdSoFksIjuGk0phxMNiIsB3KFlajBbRPu7mGNT/+eKT7+aFWDj5+Mid+MxJyPzo4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=TYl325/q9nkhKVmb9B+mbf3EkyGI58aGtVC3R+4X+B3v1/Mh2DyPc2hOxyXiwLEyT+EGEYyfevy+rA046QOVEigC18rI/3BLYlQ/Lb9mYTeFduJS1YVMigRN3EmSN8h+EY78asy02w8YPWWr+99wa3T4x8jBTKWqGEK+BunvjNk=
Received: by 10.65.97.18 with SMTP id z18mr216285qbl.1173999730645;
	Thu, 15 Mar 2007 16:02:10 -0700 (PDT)
Received: by 10.65.132.11 with HTTP; Thu, 15 Mar 2007 16:02:10 -0700 (PDT)
Message-ID: <18d205ed0703151602k4b78bccgf9cd797c0eaf6aab@mail.gmail.com>
Date: Thu, 15 Mar 2007 19:02:10 -0400
From: "Gregg Levine" <gregg.drwho8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <e81c31b60703151559g49722e05u14df2ac10aec450f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <e81c31b60703151440x44ec6d87ofad802421b3f5360@mail.gmail.com>
	<005901c7674d$95fc4870$6401a8c0@who8>
	<e81c31b60703151559g49722e05u14df2ac10aec450f@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: binutils version?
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
X-List-Received-Date: Thu, 15 Mar 2007 23:03:21 -0000

On 3/15/07, James Hartley <jjhartley@gmail.com> wrote:
> On 3/15/07, Gregg C Levine <hansolofalcon@worldnet.att.net> wrote:
> > Do you see any problems regarding the LZO version, and more importantly as
> > to where it was placed? Or just with the binary utilities?
>
> I have run into the "LZO library version 1.02 or later is required" message,
> however, I also found the following link which states that playing with the
> flags sent to the linker can be used as a workaround:
>
> http://www.arcknowledge.com/gmane.comp.boot-loaders.grub.devel/2006-04/msg00074.html
>
> Are you saying that the LZO issue is the only problem to be worked around, &
> that having binutils 2.17 is sufficient?
>
> Thanks for any clarification you can provide.
>
> Jim
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
Hello!
Yes, as a matter of fact. The LZO issue is one that's been surrounding
us for the entire period that we've been running this project.

-- 
Gregg C Levine gregg.drwho8@gmail.com
"This signature was once found posting rude
 messages in English in the Moscow subway."


