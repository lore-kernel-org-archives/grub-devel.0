Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JWjSN-0004lJ-40
	for mharc-grub-devel@gnu.org; Tue, 04 Mar 2008 21:34:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JWjSK-0004kA-3y
	for grub-devel@gnu.org; Tue, 04 Mar 2008 21:34:08 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JWjSH-0004j6-Du
	for grub-devel@gnu.org; Tue, 04 Mar 2008 21:34:07 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JWjSH-0004ix-7p
	for grub-devel@gnu.org; Tue, 04 Mar 2008 21:34:05 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <kalamatee@gmail.com>) id 1JWjSG-0004US-MM
	for grub-devel@gnu.org; Tue, 04 Mar 2008 21:34:05 -0500
Received: by ti-out-0910.google.com with SMTP id a20so1573114tia.10
	for <grub-devel@gnu.org>; Tue, 04 Mar 2008 18:34:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=SuHEvBbo9uZ3q1qTUwg7hDgm9cibqQ2T2T5NjC+LJtw=;
	b=cbqjXb0WNR0j5Moz+zD5KuoN7S7umWW2BrsipOIDL6KZIc3MqgnJe2EbfQVt0joqJib6gQM4Df5HDVlfostVJTB5HGS1WJ8xV7941oWjqxD0xRiQ8cLSnMPWWNdNoJSvjp7a/YS/6RVXa8i/bpYlVlxYIMB4fyhnhEMA3PPyk0I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=jiO74x+bP2pQl5HbTqyhzCshkT5rPHe5ToZNZReh9eZ/e3aqhB+8PuHQDyUWwg2e4A3XVtO0GS/wP25FnwUt2gaSQeYW+KK8jQ0rIr6IR9ZlcxfYu7X4zxV81MZBTlpqmKT2wwMLogW7uotTlnIQnLOVCXPcJGU4scnldk982Y0=
Received: by 10.150.195.21 with SMTP id s21mr884088ybf.114.1204684440047;
	Tue, 04 Mar 2008 18:34:00 -0800 (PST)
Received: by 10.70.16.20 with HTTP; Tue, 4 Mar 2008 18:33:59 -0800 (PST)
Message-ID: <5cc84b460803041833w328be3c7x4af3b5808395eee6@mail.gmail.com>
Date: Wed, 5 Mar 2008 02:34:00 +0000
From: Kalamatee <kalamatee@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_3235_26460242.1204684440034"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: eltorito support ..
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
X-List-Received-Date: Wed, 05 Mar 2008 02:34:08 -0000

------=_Part_3235_26460242.1204684440034
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Pavel Roskin wrote ..
>Sorry, I should have reported it earlier.

>The right fix would be to ensure that symlist.c would be invalid if the
>compiler fails, to protect compiler arguments, to capture compiler
>errors in gensymlist.sh and to recognize gensymlist.sh failure in the
>makefile.  We have several layers of protection failing here.

Ahh thanks! yes that IS the problem here.

Ive worked around it locally and ..

On VmWare LS doesnt list the cd currently - only (fd0) and (hd0)
- but atleast it boots to the rescue prompt =D
On Qemu though it seems to be working as expected - thanks for all your
help.

Ill watch for activity in the repository and see when the vmware cd issue is
resolved.

------=_Part_3235_26460242.1204684440034
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Pavel Roskin wrote ..</div>
<div>&gt;Sorry, I should have reported it earlier.&nbsp; <br><br>&gt;The right fix would be to ensure that symlist.c would be invalid if the<br>&gt;compiler fails, to protect compiler arguments, to capture compiler<br>&gt;errors in gensymlist.sh and to recognize gensymlist.sh failure in the<br>
&gt;makefile.&nbsp; We have several layers of protection failing here.</div>
<div>&nbsp;</div>
<div>Ahh thanks! yes that IS the problem here.</div>
<div>&nbsp;</div>
<div>Ive worked around it locally and ..</div>
<div>&nbsp;</div>
<div>On VmWare LS doesnt list the cd currently - only (fd0) and (hd0) -&nbsp;but&nbsp;atleast it boots to the rescue prompt =D&nbsp;</div>
<div>On Qemu though it seems to be working as expected - thanks for all your help.<br>&nbsp;</div>
<div>Ill watch for activity in the repository and see when the vmware cd issue is resolved.</div>

------=_Part_3235_26460242.1204684440034--


