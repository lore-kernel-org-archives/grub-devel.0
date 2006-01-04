Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtxyE-0003ef-EG
	for mharc-grub-devel@gnu.org; Tue, 03 Jan 2006 21:01:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtxyC-0003eZ-NE
	for grub-devel@gnu.org; Tue, 03 Jan 2006 21:01:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Etxy9-0003eE-7Q
	for grub-devel@gnu.org; Tue, 03 Jan 2006 21:01:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Etxy9-0003eA-3k
	for grub-devel@gnu.org; Tue, 03 Jan 2006 21:01:41 -0500
Received: from [64.233.182.202] (helo=nproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtxzS-0007ix-Uk
	for grub-devel@gnu.org; Tue, 03 Jan 2006 21:03:03 -0500
Received: by nproxy.gmail.com with SMTP id q29so982328nfc
	for <grub-devel@gnu.org>; Tue, 03 Jan 2006 17:59:56 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=DHQXkF8z+sjMG+KEzS8ObHo8COMnS2y4gGQdIJ42yjxfmZDXxerNkeF6Cml5jNcB/mIW+N9a3fMveb/5Zu39vUdPKe5MR2zHdmr9YZctwHCVhzfzPF/ZDFPA8EGI6qRVU/JdkdqtdXzF4aHmFq+wJkqRAnRUKz+wQdAJQ/bqelo=
Received: by 10.48.247.14 with SMTP id u14mr594210nfh;
	Tue, 03 Jan 2006 17:59:56 -0800 (PST)
Received: by 10.49.42.12 with HTTP; Tue, 3 Jan 2006 17:59:56 -0800 (PST)
Message-ID: <83c4b03b0601031759s1d2358c6h4558fddb1a2c2ac0@mail.gmail.com>
Date: Wed, 4 Jan 2006 09:59:56 +0800
From: Xun Sun <xun.sun.cn@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87zmmdfazl.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
References: <87zmmdfazl.fsf@xs4all.nl>
Subject: Re: Bison detection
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
X-List-Received-Date: Wed, 04 Jan 2006 02:01:44 -0000

On 1/4/06, Marco Gerards <mgerards@xs4all.nl> wrote:
> Hi,
>
> Because there were some bug reports regarding the detection of bison
> (it accepted and used other yacc implementations, while we really
> need bison) I changed the autoconf test.  It works for me.  I hope
> the problems are fixed now.
>

Yes, it's working now. Thanks!

> Thanks,
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
--
Thanks & regards
Xun Sun


