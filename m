Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kr2kC-0007bn-IS
	for mharc-grub-devel@gnu.org; Fri, 17 Oct 2008 23:44:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kr2k9-0007b8-QZ
	for grub-devel@gnu.org; Fri, 17 Oct 2008 23:44:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kr2k8-0007am-V5
	for grub-devel@gnu.org; Fri, 17 Oct 2008 23:44:45 -0400
Received: from [199.232.76.173] (port=51499 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kr2k8-0007ah-M8
	for grub-devel@gnu.org; Fri, 17 Oct 2008 23:44:44 -0400
Received: from fg-out-1718.google.com ([72.14.220.152]:42521)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cbraid@gmail.com>) id 1Kr2k8-0007Re-Dw
	for grub-devel@gnu.org; Fri, 17 Oct 2008 23:44:44 -0400
Received: by fg-out-1718.google.com with SMTP id l26so667635fgb.30
	for <grub-devel@gnu.org>; Fri, 17 Oct 2008 20:44:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:sender
	:to:subject:in-reply-to:mime-version:content-type:references
	:x-google-sender-auth;
	bh=M8cq0XfCI2iCUbYryaeX5bhp7n39U3LA3sHHGUMbTfw=;
	b=hw6gwDjMeP6OZz07LtrnyHvudLxXdPPhcfNwhdLghqy4K0XYOv8cuTXKtv5ukamAin
	BbaqDSqul6DMnILtVSUZ18HLeCMCVkzjRsMXT5/1drUz3VLOtV1GDhBy1E5ZvIFtKxIO
	WpGgWAP7K4no+afD3g/fQVOQNnltBtpZC0xpo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:sender:to:subject:in-reply-to:mime-version
	:content-type:references:x-google-sender-auth;
	b=w7le3GMnW3PLfr2EnC3jjT83CT0u+PTgUpkG2uA2vD11ngfhipA11OJuNLVofENO8z
	Q/Bsafv0pExyG8zbw8p2QkSRiXj0uC4zldt1j+OgPpxfkXbxmAuwmVurdJfuJjumESdD
	R9Mf6HzMARjeqv3al2aG9Yljy2IhMoRkZftPc=
Received: by 10.181.146.11 with SMTP id y11mr1841737bkn.60.1224301481463;
	Fri, 17 Oct 2008 20:44:41 -0700 (PDT)
Received: by 10.181.15.13 with HTTP; Fri, 17 Oct 2008 20:44:41 -0700 (PDT)
Message-ID: <a03a0f1a0810172044o787b3ffy4e53db4ff8c84c9@mail.gmail.com>
Date: Sat, 18 Oct 2008 13:44:41 +1000
From: "Cameron Braid" <cameron@braid.com.au>
Sender: cbraid@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <48f88469.4403be0a.4f8a.ffffe15a@mx.google.com>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_10416_30409371.1224301481431"
References: <48f88469.4403be0a.4f8a.ffffe15a@mx.google.com>
X-Google-Sender-Auth: e572e68f252bbba1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: forgot passwd, cannot login, [rd]init=/bin/sh don't work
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
X-List-Received-Date: Sat, 18 Oct 2008 03:44:46 -0000

------=_Part_10416_30409371.1224301481431
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

On Fri, Oct 17, 2008 at 10:26 PM, James Shewey <jdshewey@gmail.com> wrote:

> Grub does not manage ubuntu or debian's (or any other distribution's)
> repositories and has no control  over how often these distros recompile and
> update these packages. Only their own codebase which is stored in their svn
> codebase. Debian'snewest package is a little out of date, and ubuntu's
> newest  package is _really_ out of date. This means that your patch may have
> already installed your patch in the grub2 codebase and by installing fro
> your distributon's repository, you wouldn't even know. This means that you
> can  either  a) file a bug report with your distrbution and wait for the
> package to propigate (which cold take up to 6 mos for ubuntu for the jaunty
> jackalope 9.04 release and even longer for debian, depending. You could
> speed this up by running the alpha version of your distro, but this is not
> recommended.) or b) break down and install from grub2 svn. Installing from
> svn is not very hard. The commands are:
>
> svn co http://url
> Cd grub2
> ./configure
> make
> sudo make install
>
> You would need to look up the url for the grub svn though. Also be aware
> that grub2 will not compile on a 64 bit system yet.
>

cameronbraid@beast:grub2$ svn info
Path: .
URL: svn://svn.sv.gnu.org/grub/trunk/grub2
Repository Root: svn://svn.sv.gnu.org/grub
Repository UUID: d0de0278-0dc1-4c01-8a07-af38b3205e46
Revision: 1886
Node Kind: directory
Schedule: normal
Last Changed Author: robertmh
Last Changed Rev: 1886
Last Changed Date: 2008-10-05 20:51:23 +1000 (Sun, 05 Oct 2008)

cameronbraid@beast:grub2$ uname -a
Linux beast 2.6.24-19-generic #1 SMP Wed Aug 20 17:53:40 UTC 2008
*x86_64*GNU/Linux

Compiles fine for me

Cameron




>
> James
>
> -----Original Message-----
> From: jidanni@jidanni.org
> Sent: Wednesday, October 15, 2008 2:41 PM
> To: grub-devel@gnu.org
> Subject: Re: forgot passwd, cannot login, [rd]init=/bin/sh don't work
>
> Can somebody please integrate my patches? For the parent article and
> the "grub-install message should mention --recheck" article.
>
> I am a mere "apt-get install" user. I fear if I learn your whole
> source code system, and finally make an official patch, it too will
> fall on deaf ears.
>
> As I expect I will only have one patch per three years, please
> integrate it for me. Thanks.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_10416_30409371.1224301481431
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div dir="ltr"><br><br><div class="gmail_quote">On Fri, Oct 17, 2008 at 10:26 PM, James Shewey <span dir="ltr">&lt;<a href="mailto:jdshewey@gmail.com">jdshewey@gmail.com</a>&gt;</span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Grub does not manage ubuntu or debian&#39;s (or any other distribution&#39;s) repositories and has no control &nbsp;over how often these distros recompile and update these packages. Only their own codebase which is stored in their svn codebase. Debian&#39;snewest package is a little out of date, and ubuntu&#39;s newest &nbsp;package is _really_ out of date. This means that your patch may have already installed your patch in the grub2 codebase and by installing fro your distributon&#39;s repository, you wouldn&#39;t even know. This means that you can &nbsp;either &nbsp;a) file a bug report with your distrbution and wait for the package to propigate (which cold take up to 6 mos for ubuntu for the jaunty jackalope 9.04 release and even longer for debian, depending. You could speed this up by running the alpha version of your distro, but this is not recommended.) or b) break down and install from grub2 svn. Installing from svn is not very hard. The commands are:<br>

<br>
svn co <a href="http://url" target="_blank">http://url</a><br>
Cd grub2<br>
./configure<br>
make<br>
sudo make install<br>
<br>
You would need to look up the url for the grub svn though. Also be aware that grub2 will not compile on a 64 bit system yet.<br>
<font color="#888888"></font></blockquote><div><br>cameronbraid@beast:grub2$ svn info<br>Path: .<br>URL: svn://<a href="http://svn.sv.gnu.org/grub/trunk/grub2">svn.sv.gnu.org/grub/trunk/grub2</a><br>Repository Root: svn://<a href="http://svn.sv.gnu.org/grub">svn.sv.gnu.org/grub</a><br>
Repository UUID: d0de0278-0dc1-4c01-8a07-af38b3205e46<br>Revision: 1886<br>Node Kind: directory<br>Schedule: normal<br>Last Changed Author: robertmh<br>Last Changed Rev: 1886<br>Last Changed Date: 2008-10-05 20:51:23 +1000 (Sun, 05 Oct 2008)<br>
<br>cameronbraid@beast:grub2$ uname -a<br>Linux beast 2.6.24-19-generic #1 SMP Wed Aug 20 17:53:40 UTC 2008 <b>x86_64</b> GNU/Linux<br><br>Compiles fine for me<br><br>Cameron<br><br><br>&nbsp;</div><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<font color="#888888"><br>
James<br>
</font><div><div></div><div class="Wj3C7c"><br>
-----Original Message-----<br>
From: <a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a><br>
Sent: Wednesday, October 15, 2008 2:41 PM<br>
To: <a href="mailto:grub-devel@gnu.org">grub-devel@gnu.org</a><br>
Subject: Re: forgot passwd, cannot login, [rd]init=/bin/sh don&#39;t work<br>
<br>
Can somebody please integrate my patches? For the parent article and<br>
the &quot;grub-install message should mention --recheck&quot; article.<br>
<br>
I am a mere &quot;apt-get install&quot; user. I fear if I learn your whole<br>
source code system, and finally make an official patch, it too will<br>
fall on deaf ears.<br>
<br>
As I expect I will only have one patch per three years, please<br>
integrate it for me. Thanks.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br></div>

------=_Part_10416_30409371.1224301481431--


