Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N1r45-0004uC-IK
	for mharc-grub-devel@gnu.org; Sat, 24 Oct 2009 20:34:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N1r43-0004tZ-Ef
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:34:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N1r3z-0004pt-Ct
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:34:31 -0400
Received: from [199.232.76.173] (port=53274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N1r3z-0004pq-AI
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:34:27 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:51925)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <richardvoigt@gmail.com>) id 1N1r3y-00058v-WC
	for grub-devel@gnu.org; Sat, 24 Oct 2009 20:34:27 -0400
Received: by bwz7 with SMTP id 7so1512071bwz.26
	for <grub-devel@gnu.org>; Sat, 24 Oct 2009 17:34:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=plZ1rFY7SLEklg7zSrA8SCSWhHWDUvie42S6Cthv/PM=;
	b=YYVtpgJaRM1PIMs+nKbAkOM2Q4M6BVzrw0IRPjCyzQ13QqKKACVHF9Ypu1fvhwd6Gk
	kKQX4PowaqHli1D4jpdZed7kWsKAPZxmq7S3QDnbInv9REJC7iw2jV4Hhl6Md4Ni69ft
	GZVP679OZRX0WAoOXMyt98XCilztDJzSC/Zdg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=TcWU8mI+O/Gu1Qagme9jrskTnMQ4dCfUkc73EoTySjwG9Tzn34+jimGkscrOQq2CoR
	AwqDu/N5QE3NdVKjMbG9FjUcajSXIzOE6RexdjUrk3CRIqrcHOabt/JttRbb5vj6jMH+
	LDloF773dU3gdXkPa5qdcTqYlYBc2BHgc1nAA=
MIME-Version: 1.0
Received: by 10.239.144.79 with SMTP id n15mr1056040hba.107.1256430862336; 
	Sat, 24 Oct 2009 17:34:22 -0700 (PDT)
In-Reply-To: <4AE38EB4.7020502@zbh.uni-hamburg.de>
References: <4AB65A8C.9020809@zbh.uni-hamburg.de>
	<4ACF7891.40702@zbh.uni-hamburg.de>
	<a5d587fb0910091354l2e249158l6a2db6f64daee215@mail.gmail.com>
	<4ADCC668.4090006@zbh.uni-hamburg.de>
	<ca0f59980910192031w768038ua911b141271ff559@mail.gmail.com>
	<4AE2D260.3020300@zbh.uni-hamburg.de>
	<ca0f59980910240317l6a68b826k2011dd494199c2c8@mail.gmail.com>
	<4AE2D75D.8030306@zbh.uni-hamburg.de>
	<ca0f59980910240338g792b69c8md70caf553eed458d@mail.gmail.com>
	<4AE38EB4.7020502@zbh.uni-hamburg.de>
Date: Sat, 24 Oct 2009 19:34:22 -0500
Message-ID: <2e59e6970910241734h750760cwf508ff8d205889c4@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Macbook, Efi, Display mode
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
X-List-Received-Date: Sun, 25 Oct 2009 00:34:31 -0000

> I have an idea what might be wrong in my gentoo kernel. I hope I find
> the time for a little bit of testing, tomorrow.

Did you compile it yourself (emerge
gentoo-sources/vanilla-sources/hardened-sources then make menuconfig
then make bzImage) or did you use genkernel?

>
> greetings,
>
> Stefan
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


