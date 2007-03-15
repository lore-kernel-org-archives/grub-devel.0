Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HRyvs-0004FN-TZ
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2007 19:00:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HRyvr-0004Ek-7u
	for grub-devel@gnu.org; Thu, 15 Mar 2007 19:00:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HRyvp-0004Du-Mr
	for grub-devel@gnu.org; Thu, 15 Mar 2007 19:00:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HRyvp-0004Dp-Bp
	for grub-devel@gnu.org; Thu, 15 Mar 2007 18:00:25 -0500
Received: from ug-out-1314.google.com ([66.249.92.173])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jjhartley@gmail.com>) id 1HRyul-00018A-98
	for grub-devel@gnu.org; Thu, 15 Mar 2007 18:59:20 -0400
Received: by ug-out-1314.google.com with SMTP id j3so601875ugf
	for <grub-devel@gnu.org>; Thu, 15 Mar 2007 15:59:16 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=c1e6e26Ltr7oSmIdjRkZPKwLPw8qOdPOlOfBfF7cixu9vB17swNtaY8deMk9IUGwVcycoYZDUkauhbBuSjFgbc8SjUK+hOpHBHiy62+WJV7irY9jrIY6gQiuM7kfeY2d4NilxLkVYf5abqTC6cLOG2Yu4P/+rtXhgBVjRshmX0c=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=qCwor5MN5UDjhGdkeLm3v+ZYTLNooQpHQFZyvK2rY5/PlKVY4abqI5Egeae7k3a7i4HjXgo/DWnpTQaAzf9+g15nU59KrAJjLGQLaPOyRdPREA9rBsZ5ACJ9SO3wMlsRLhhceVOsclefbF3d90A/O14d00pnyfDPVbVC8lF0Wb4=
Received: by 10.114.200.2 with SMTP id x2mr475187waf.1173999555230;
	Thu, 15 Mar 2007 15:59:15 -0700 (PDT)
Received: by 10.114.135.2 with HTTP; Thu, 15 Mar 2007 15:59:15 -0700 (PDT)
Message-ID: <e81c31b60703151559g49722e05u14df2ac10aec450f@mail.gmail.com>
Date: Thu, 15 Mar 2007 14:59:15 -0800
From: "James Hartley" <jjhartley@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <005901c7674d$95fc4870$6401a8c0@who8>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_72681_26661692.1173999555185"
References: <e81c31b60703151440x44ec6d87ofad802421b3f5360@mail.gmail.com>
	<005901c7674d$95fc4870$6401a8c0@who8>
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
X-List-Received-Date: Thu, 15 Mar 2007 23:00:27 -0000

------=_Part_72681_26661692.1173999555185
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On 3/15/07, Gregg C Levine <hansolofalcon@worldnet.att.net> wrote:
>
> Do you see any problems regarding the LZO version, and more importantly as
> to where it was placed? Or just with the binary utilities?


I have run into the "LZO library version 1.02 or later is required" message,
however, I also found the following link which states that playing with the
flags sent to the linker can be used as a workaround:

http://www.arcknowledge.com/gmane.comp.boot-loaders.grub.devel/2006-04/msg00074.html

Are you saying that the LZO issue is the only problem to be worked around, &
that having binutils 2.17 is sufficient?

Thanks for any clarification you can provide.

Jim

------=_Part_72681_26661692.1173999555185
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On 3/15/07, <b class="gmail_sendername">Gregg C Levine</b> &lt;<a href="mailto:hansolofalcon@worldnet.att.net" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">hansolofalcon@worldnet.att.net</a>&gt; wrote:
<div><span class="gmail_quote"></span><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Do you see any problems regarding the LZO version, and more importantly as<br>to where it was placed? Or just with the binary utilities?</blockquote><div><br>I have run into the &quot;LZO library version 1.02 or later is required&quot; message, however, I also found the following link which states that playing with the flags sent to the linker can be used as a workaround:
<br><br><a href="http://www.arcknowledge.com/gmane.comp.boot-loaders.grub.devel/2006-04/msg00074.html" target="_blank" onclick="return top.js.OpenExtLink(window,event,this)">http://www.arcknowledge.com/gmane.comp.boot-loaders.grub.devel/2006-04/msg00074.html
</a><br><br>Are you saying that the LZO issue is the only problem to be worked around, &amp; that having binutils 2.17 is sufficient?<br><br>Thanks for any clarification you can provide.<br><br>Jim<br></div></div><br>

------=_Part_72681_26661692.1173999555185--


