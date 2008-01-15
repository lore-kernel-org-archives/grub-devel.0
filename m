Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEoS3-0005Em-O2
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEoS2-0005EQ-HE
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEoS0-0005Dd-Qj
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEoS0-0005DY-N7
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:44 -0500
Received: from wr-out-0506.google.com ([64.233.184.234])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JEoS0-0001ei-Ie
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:44 -0500
Received: by wr-out-0506.google.com with SMTP id 37so191511wra.12
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 08:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=qeGm4Hy2QBpSe63PNZ+84MJJf0/yorQULLWwy/PsYnU=;
	b=BA6T5Zv27AyOvHe4FlN72VIgC+Gcz8NB1iNTvCIQgr+dTfMrqTSMNSPPcp+lufEQP+M7Gukaw5ulbKjAJIJsQ1l3DHi7EVh4oYVGQgbpWlKwy6SpmSUdVYM4BDhZI/Q6NQizwJkNoZ4WWIFq60GTHMVwZOY8dzlrP1zK+c+GQqk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=m3syfhJzu4p1H23bVljBpacikq8RX1x5cREiC+0gghWlIvZHSdQvvD8xCbrjH8Pl24X27reh8w1BcdrM7lozLMMq8EbH+xIGADSFYECR5nHyyrvuV3ln7cmk3w4M9mdL/+up52UXQcxK7O/1CgJXn+pN9nEpl/qVjyKxo9tYOoY=
Received: by 10.150.135.2 with SMTP id i2mr3031641ybd.127.1200413743219;
	Tue, 15 Jan 2008 08:15:43 -0800 (PST)
Received: by 10.35.110.12 with HTTP; Tue, 15 Jan 2008 08:15:43 -0800 (PST)
Message-ID: <ca0f59980801150815jac5a02fm821bce0e95bfebdc@mail.gmail.com>
Date: Wed, 16 Jan 2008 00:15:43 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bq7nyt5b.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980801090921x7403159fjd40f89f4e272574d@mail.gmail.com>
	<ca0f59980801120051k33abcf07wc7c387dde7dfa718@mail.gmail.com>
	<ca0f59980801130049w7f3ab6f9rfe17821510424d6e@mail.gmail.com>
	<874pdhh920.fsf@xs4all.nl>
	<ca0f59980801140836m429c1db6r9026b49dfb936a51@mail.gmail.com>
	<87abn74ajo.fsf@xs4all.nl>
	<ca0f59980801150554hf8c173egef24ee00134340b0@mail.gmail.com>
	<87k5mbyxj4.fsf@xs4all.nl>
	<ca0f59980801150636t114baa79h76c6253d3cea8ff5@mail.gmail.com>
	<87bq7nyt5b.fsf@xs4all.nl>
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: [PATCH] jpeg image reader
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
X-List-Received-Date: Tue, 15 Jan 2008 16:15:46 -0000

On Jan 16, 2008 12:01 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
> The license state that their README should be distributed together
> with GRUB 2, if I understand it correctly.  As you might guess, this
> is not acceptable.  Please be careful when using code from other
> projects (or even better: totally avoid it!), at least tell us you did
> so when submitting a patch.  Are you sure only the color space
> conversion and the IDCT are the only things from the jpeg group you
> used?  Please double check...
>
> If it is only color space conversion and IDCT, I am sure we can write
> our own code for this.  If you do now have the knowledge, I can help
> you with this or point you to some documentation, if you'd like.
>
> I hope you understand my situation...  I really like your code and I
> want to help in any way to integrate it into GRUB 2.

I think the color conversion is easy, i can change it myself. but idct
is tricky, it use AA&N algorithm, which is the only effective
solution. besides, the code is not exactly the same, i just take the
basic idea. (it's in jidctfst.c)

-- 
Bean


