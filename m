Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HS3G5-0004c9-Fz
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 23:37:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HS3G3-0004bt-MB
	for grub-devel@gnu.org; Thu, 15 Mar 2007 23:37:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HS3G2-0004bd-B0
	for grub-devel@gnu.org; Thu, 15 Mar 2007 23:37:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HS3G1-0004bY-VY
	for grub-devel@gnu.org; Thu, 15 Mar 2007 22:37:34 -0500
Received: from wr-out-0506.google.com ([64.233.184.227])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjhartley@gmail.com>) id 1HS3Ex-00087x-6t
	for grub-devel@gnu.org; Thu, 15 Mar 2007 23:36:27 -0400
Received: by wr-out-0506.google.com with SMTP id 76so352769wra
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 20:36:26 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=L3r0slLnsTMG9bF7JmA9oMb48feAy3q+X1VdmHNI9biOZAN0yJx42ndY0+Zrm9K8updOLXT+mNXW9LiZmE1WIq0KvRV4b1YfbsiuI5A4K7f+UnH5Ezv0pEcB136iddQg/CxViAxKeLOPWuxMi52xbWHDBPRr0l6K2J4idge8fUA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=nITJFQ9OQgvJILJ6a8jQ+yTXnaidRJt6w+rUu0LwFj3iVSO0hRj3fWL16q52aLomUlwSrF6iiytMl2AHNQe+65Jp/O6xw8xJ0CxNOAaGJHAZ/eBwweoANyR7/nENntFq2odnNdwy3ZsfX5eXQ9/eXZ/WWSt9bJg586yk3P+p6xw=
Received: by 10.114.183.1 with SMTP id g1mr550791waf.1174016186305;
	Thu, 15 Mar 2007 20:36:26 -0700 (PDT)
Received: by 10.114.135.2 with HTTP; Thu, 15 Mar 2007 20:36:26 -0700 (PDT)
Message-ID: <e81c31b60703152036rcbd4565x97864e4d6c2078eb@mail.gmail.com>
Date: Thu, 15 Mar 2007 19:36:26 -0800
From: "James Hartley" <jjhartley@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <18d205ed0703151602k4b78bccgf9cd797c0eaf6aab@mail.gmail.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_75754_20475132.1174016186252"
References: <e81c31b60703151440x44ec6d87ofad802421b3f5360@mail.gmail.com>
	<005901c7674d$95fc4870$6401a8c0@who8>
	<e81c31b60703151559g49722e05u14df2ac10aec450f@mail.gmail.com>
	<18d205ed0703151602k4b78bccgf9cd797c0eaf6aab@mail.gmail.com>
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
X-List-Received-Date: Fri, 16 Mar 2007 03:37:36 -0000

------=_Part_75754_20475132.1174016186252
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On 3/15/07, Gregg Levine <gregg.drwho8@gmail.com> wrote:
>
> Yes, as a matter of fact. The LZO issue is one that's been surrounding
> us for the entire period that we've been running this project.
>
> In attempting to build GRUB 1.95, I'm still running into the "LZO library
version 1.02 or later is required" after having set BUILD_CFLAGS,
BUILD_LDFLAGS, & CFLAGS set as the following in ~/.profile on OpenBSD 3.9:

BUILD_LDFLAGS=-L/usr/local/lib
BUILD_CFLAGS=-I/usr/local/include
CFLAGS=-I/usr/local/include

The LZO libraries are installed in:

/usr/local/lib/liblzo.a
/usr/local/lib/liblzo.la
/usr/local/lib/liblzo.so.1.0


Are there any other suggestions on how I might get around this error?

Thanks.

Jim

------=_Part_75754_20475132.1174016186252
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On 3/15/07, <b class="gmail_sendername">Gregg Levine</b> &lt;<a href="mailto:gregg.drwho8@gmail.com" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">gregg.drwho8@gmail.com</a>&gt; wrote:<div><span class="gmail_quote">
</span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Yes, as a matter of fact. The LZO issue is one that&#39;s been surrounding<br>us for the entire period that we&#39;ve been running this project.<br><br></blockquote></div>In attempting to build GRUB 1.95, I&#39;m still running into the &quot;LZO library version 
1.02 or later is required&quot; after having set BUILD_CFLAGS, BUILD_LDFLAGS, &amp; CFLAGS set as the following in ~/.profile on OpenBSD 3.9:<br><br>BUILD_LDFLAGS=-L/usr/local/lib<br>BUILD_CFLAGS=-I/usr/local/include<br>
CFLAGS=-I/usr/local/include<br><br>The LZO libraries are installed in:<br><br>/usr/local/lib/liblzo.a<br>/usr/local/lib/liblzo.la<br>/usr/local/lib/liblzo.so.1.0<br><br><br>Are there any other suggestions on how I might get around this error?
<br><br>Thanks.<br><br>Jim<br>

------=_Part_75754_20475132.1174016186252--


