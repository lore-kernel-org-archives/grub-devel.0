Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDmvw-0007Kn-JE
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 15:54:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDmvt-0007J9-RJ
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:54:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDmvs-0007Ht-0L
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:54:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDmvr-0007Hj-N7
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:54:03 -0400
Received: from wr-out-0506.google.com ([64.233.184.226])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1IDmvr-0003uY-9T
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:54:03 -0400
Received: by wr-out-0506.google.com with SMTP id 55so224203wri
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 12:53:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=qA27MWPNvNBcrVkALqWI1/Riq5nprqm5azvbdQHRkPrDen2PXeWqt8vtlEj09mgjhHCqvuSUvZtcoFY0jhCne/xvKmpfNam4P7JLxA9tx7E3+2uZKpViD023tbuodbUVkhD7KCPsM+tzcXAYMwsKQuFKUn+OntNnMkybCq8lE6Q=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=JioZEc27zm2s3nh1/e09lV7yTuzDD+b8XwnbuXGpE0PpKiK+dYGqavQHbikD0xZCL2S1MkjR5tMtvN4jg986TFShuPakNrkJIaBWhOIPPmW7GxRSTQvtqpZr0VszTkqNFsT0SvD5ixSx3KacMWS7Y7tdIc4BtqJvK6QSb206rkE=
Received: by 10.100.13.12 with SMTP id 12mr567953anm.1185393238443;
	Wed, 25 Jul 2007 12:53:58 -0700 (PDT)
Received: by 10.100.47.3 with HTTP; Wed, 25 Jul 2007 12:53:58 -0700 (PDT)
Message-ID: <9f50a7a00707251253n41e657ffw6df365636bc4fcf9@mail.gmail.com>
Date: Wed, 25 Jul 2007 14:53:58 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <ed88bdf20707251231u3a7940d5we6c28ca98494d8c3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ed88bdf20707251231u3a7940d5we6c28ca98494d8c3@mail.gmail.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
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
X-List-Received-Date: Wed, 25 Jul 2007 19:54:06 -0000

Just pulled fresh CVS and things do work. What needs to happen is that
need to check in new .mk files. I'll generate new .mk files form the
new .rmk files and all will be well.

Normally when building grub I do:
./autogen <-- to generate the .mk files
./configure
make


So put in the new .mk files for those you normally just start with
configure and may not have ruby on there system.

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


