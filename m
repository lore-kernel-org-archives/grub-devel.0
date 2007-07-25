Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDmn5-0005KD-04
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 15:44:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDmn2-0005FK-LB
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:44:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDmn1-0005Co-5H
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:44:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDmn1-0005CO-0j
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:44:55 -0400
Received: from an-out-0708.google.com ([209.85.132.247])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IDmmz-0002Cu-DC
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:44:53 -0400
Received: by an-out-0708.google.com with SMTP id c25so51485ana
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 12:44:38 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=RQ/qPkWnQJ1msreGKZeBhJBDrg0PIt3ZOJr2n5bs3SDTKWz1jKyien4SNzWaBFdOnCPV1rTyfNaQLctkWlFwd5mxkP0vGbs6FjZSWMSM3X7N514RA/7Uz1/VgPY6XOPY9BY4VkCt2SlqWoq4uhnr+kE4B8wYzENplZ5ilMY7OyM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=e8PzvYOsyv2SN0ksEzbaQ6ye5rIRXL582RtbH7r5lQSNiMUzSLKTEHjeUx1VqWIACTzAeNvKR1l7lDOUfCoSTVYUutD/s8jcKjFHUjGALZkfuH66tvW9AWAZxJ+YAKAqdxhuhVMigufg0Oz5lZxhzAVezQ2gknj2h0kI+aojB/U=
Received: by 10.100.190.8 with SMTP id n8mr568246anf.1185392678352;
	Wed, 25 Jul 2007 12:44:38 -0700 (PDT)
Received: by 10.100.47.3 with HTTP; Wed, 25 Jul 2007 12:44:38 -0700 (PDT)
Message-ID: <9f50a7a00707251244o5a7be34fu562568626e25bce3@mail.gmail.com>
Date: Wed, 25 Jul 2007 14:44:38 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ed88bdf20707251231u3a7940d5we6c28ca98494d8c3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ed88bdf20707251231u3a7940d5we6c28ca98494d8c3@mail.gmail.com>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: Grub2 does not compile anymore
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
X-List-Received-Date: Wed, 25 Jul 2007 19:44:57 -0000

I'll fix this .. something didn't make it in to the grub CVS .. Thanks!

On 7/25/07, Julien Ranc <julien.ranc@gmail.com> wrote:
> Hi,
>
> Since last commit to the CVS by Jerone, Grub2 does not compile, at least for
> i386-pc target :
>
> The file multiboot.h is expected to be in the include/grub/machine/
> directory (which is for me include/grub/i386/pc), but is in include/ and
> include/grub.
> Copying the file in the good directory corrects the problem.
>
> Thanks to nyu on IRC for helping me with that.
>
> --
> Julien RANC
> julien.ranc@gmail.com
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


