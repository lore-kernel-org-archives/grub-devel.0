Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JzTvp-0007HV-RG
	for mharc-grub-devel@gnu.org; Fri, 23 May 2008 05:51:25 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JzTvn-0007Gd-CN
	for grub-devel@gnu.org; Fri, 23 May 2008 05:51:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JzTvm-0007Fv-G1
	for grub-devel@gnu.org; Fri, 23 May 2008 05:51:22 -0400
Received: from [199.232.76.173] (port=34004 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JzTvl-0007Fq-SE
	for grub-devel@gnu.org; Fri, 23 May 2008 05:51:22 -0400
Received: from nf-out-0910.google.com ([64.233.182.190]:39687)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <niraj17@gmail.com>) id 1JzTvl-0004fE-BK
	for grub-devel@gnu.org; Fri, 23 May 2008 05:51:21 -0400
Received: by nf-out-0910.google.com with SMTP id c7so279330nfi.26
	for <grub-devel@gnu.org>; Fri, 23 May 2008 02:51:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=rD7sdL8oF9nlk6Dal5hIB/XqV1c67gwk/SEHmK9ZWnw=;
	b=FmHGcvGqI31in2gQAspxfJm+NccUvazEtQz9rN9uqyx/szzmckQEiQPwKNtNbAdDUJapPWSadpPOObc1b1RAjpNkF4v26NFJ9Am11L58IproxF5VPL0b2IpHWbESmIUsFuqU22y8SZfccil+3WixHRle8Yztxx8jKv1/BLUwHYI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UgP/fSgG2ZuRGiAzNl3/WBmyhvF1hf+n2kVW2bCCvk8XdcWc/ErRuyadC3txOl/A90QRZZpTY3dugE7+WM5HajQE67RyOT1LsCFbvKRWcpbe/gl76/P1lsSQu7/1Sm0VCwGlAS0xszecVZ8RjXTxIpHXrOrjgqWgUcXr+bBuo24=
Received: by 10.210.36.8 with SMTP id j8mr960716ebj.155.1211536280099;
	Fri, 23 May 2008 02:51:20 -0700 (PDT)
Received: by 10.210.119.12 with HTTP; Fri, 23 May 2008 02:51:20 -0700 (PDT)
Message-ID: <b82a89170805230251m19ae5bc9u71e087afd91c314f@mail.gmail.com>
Date: Fri, 23 May 2008 15:21:20 +0530
From: "Niraj kumar" <niraj17@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87fxs9eagq.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <b82a89170805210729y504c4dc0t9d77ac5e2948b860@mail.gmail.com>
	<87fxs9eagq.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: ext4 support in grub2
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
X-List-Received-Date: Fri, 23 May 2008 09:51:24 -0000

On Fri, May 23, 2008 at 1:08 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi, Nijar,
>
> "Niraj kumar" <niraj17@gmail.com> writes:
>
>> Just wanted to know if anybody is working on supporting ext4 or
>> are there any patches already?
>>
>> If there is nothing, maybe I can try something.
>
> ext4 support for GRUB 2 would be appreciated :-)
>
> Can we assume you are working on this?

Yes...okay, I will be working on this.

-Niraj

>
> --
> Marco
>


