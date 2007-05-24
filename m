Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hr9AM-0004s3-RJ
	for mharc-grub-devel@gnu.org; Thu, 24 May 2007 04:59:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hr9AL-0004p9-9X
	for grub-devel@gnu.org; Thu, 24 May 2007 04:59:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hr9AJ-0004jk-0j
	for grub-devel@gnu.org; Thu, 24 May 2007 04:59:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hr9AI-0004jS-SC
	for grub-devel@gnu.org; Thu, 24 May 2007 04:59:22 -0400
Received: from wx-out-0506.google.com ([66.249.82.239])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1Hr9AG-0007vo-F4
	for grub-devel@gnu.org; Thu, 24 May 2007 04:59:21 -0400
Received: by wx-out-0506.google.com with SMTP id h26so362864wxd
	for <grub-devel@gnu.org>; Thu, 24 May 2007 01:59:13 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=JcT7wVMTyeeg9UJuGZcFDHEeBk0sD+jRq5x3KWDWosZiIH0ahuyqGYKywSISdYozJOGQQTPDh3zY4po+J0JbfxQ8dQFxRsZgsNJDQxADhbDDdqxV5RLj4RpqkOV6Qd82G65vInUYuLiGwr6ahJ4DA3sAgNJlvHzFgDe55Ysb/lk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=h2Z1T3vrT2CtWtbT6RpSt+AOsWAltIYSxl1S0sO76o4N0z27VklfuX7uKyySYDU6x0bld1+ZoqNElIxKUgO58m5AHXf3MGpX6SJWvTh+T520t2+pIvTih/GCyL+iWuzNyFgGAhkCU590TDpN3F13GYs5E2IuWq1wqR642LFhbRo=
Received: by 10.90.93.6 with SMTP id q6mr1552060agb.1179997152969;
	Thu, 24 May 2007 01:59:12 -0700 (PDT)
Received: by 10.90.26.9 with HTTP; Thu, 24 May 2007 01:59:12 -0700 (PDT)
Message-ID: <ed88bdf20705240159r66e002aem61fe5958a4a481dc@mail.gmail.com>
Date: Thu, 24 May 2007 10:59:12 +0200
From: "Julien Ranc" <julien.ranc@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <10779735.post@talk.nabble.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_84968_26791437.1179997152929"
References: <10779735.post@talk.nabble.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: TPM chip and Grub bootloader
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
X-List-Received-Date: Thu, 24 May 2007 08:59:25 -0000

------=_Part_84968_26791437.1179997152929
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

There already exist a patched version of Grub (not Grub 2, as far as I
know), named TrustedGrub, available at this address :
http://www.prosec.rub.de/trusted_grub.html

I never tried it though, so I won't be able to assist you in using it.

Hope that helps.

2007/5/24, karmo <myfreneticvisions-grub@yahoo.it>:
>
>
> hi
> i want to program Grub to use the TPM chip to load certified Operating
> System (like windows or redhat, it doesn't matter....but perhaps i will
> use
> a redhat versione).
> can you give me documents about how to do this?
> thanks
>
> ps sorry for my scholastic english ;)
> --
> View this message in context:
> http://www.nabble.com/TPM-chip-and-Grub-bootloader-tf3808785.html#a10779735
> Sent from the Grub - Dev mailing list archive at Nabble.com.
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Julien RANC
julien.ranc@gmail.com

------=_Part_84968_26791437.1179997152929
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

There already exist a patched version of Grub (not Grub 2, as far as I know), named TrustedGrub, available at this address : <a href="http://www.prosec.rub.de/trusted_grub.html">http://www.prosec.rub.de/trusted_grub.html</a>
<br><br>I never tried it though, so I won&#39;t be able to assist you in using it.<br><br>Hope that helps.<br><br><div><span class="gmail_quote">2007/5/24, karmo &lt;<a href="mailto:myfreneticvisions-grub@yahoo.it">myfreneticvisions-grub@yahoo.it
</a>&gt;:</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>hi<br>i want to program Grub to use the TPM chip to load certified Operating
<br>System (like windows or redhat, it doesn&#39;t matter....but perhaps i will use<br>a redhat versione).<br>can you give me documents about how to do this?<br>thanks<br><br>ps sorry for my scholastic english ;)<br>--<br>
View this message in context: <a href="http://www.nabble.com/TPM-chip-and-Grub-bootloader-tf3808785.html#a10779735">http://www.nabble.com/TPM-chip-and-Grub-bootloader-tf3808785.html#a10779735</a><br>Sent from the Grub - Dev mailing list archive at 
<a href="http://Nabble.com">Nabble.com</a>.<br><br><br><br>_______________________________________________<br>Grub-devel mailing list<br><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">
http://lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br><br clear="all"><br>-- <br>Julien RANC<br><a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a>

------=_Part_84968_26791437.1179997152929--


