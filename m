Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrAnS-0003KL-Dd
	for mharc-grub-devel@gnu.org; Sat, 18 Oct 2008 08:20:42 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrAnP-0003Jq-Qt
	for grub-devel@gnu.org; Sat, 18 Oct 2008 08:20:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrAnO-0003JW-3w
	for grub-devel@gnu.org; Sat, 18 Oct 2008 08:20:38 -0400
Received: from [199.232.76.173] (port=39592 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrAnN-0003JM-Ur
	for grub-devel@gnu.org; Sat, 18 Oct 2008 08:20:38 -0400
Received: from ey-out-1920.google.com ([74.125.78.145]:37125)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <stevetrot@gmail.com>) id 1KrAnN-0001CB-Ds
	for grub-devel@gnu.org; Sat, 18 Oct 2008 08:20:37 -0400
Received: by ey-out-1920.google.com with SMTP id 4so339518eyg.24
	for <grub-devel@gnu.org>; Sat, 18 Oct 2008 05:20:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:from:to
	:in-reply-to:content-type:x-mailer:mime-version:subject:date
	:references; bh=YabKsPMNvvBiQsCeqFyPpM/FtfbTn6D0iYwDYJC1zuY=;
	b=b2ZKl4N38grAIMMOZQ1rGHBuFPhgd64GDqKd27IUYfI7/xx6iOWX3joBlFJyDDEoV5
	Eq+PJcQzxk4qJaWY+eBLCJTsqmC6HAA/DXB15fHdIe5c1NJkjVFmAH6+cX3wb04OnWtU
	+Ua08+Lf0JckMeO7wSXvDxVRDUXv6xdCCkDfc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:from:to:in-reply-to:content-type:x-mailer:mime-version
	:subject:date:references;
	b=EklAvS/kywvC50gpsfm1XS2HFS7iLftwZmE1Z1CMSRmSiMVxNW9MpyxY2QnjFCWcsQ
	yrGrB0/nImornbwGphuI+NOVbLfo8Q4o4S0bNRx/KE/eEhJ9Db5wrdlZu0TWm1MGsMZ+
	iBXFCzAdt1a3L1BEBlMZ5Cx8UDWdAO7i8QaMU=
Received: by 10.210.119.5 with SMTP id r5mr5825810ebc.89.1224332435938;
	Sat, 18 Oct 2008 05:20:35 -0700 (PDT)
Received: from ?10.42.17.143? ([82.132.136.211])
	by mx.google.com with ESMTPS id k10sm3385224nfh.25.2008.10.18.05.20.31
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 18 Oct 2008 05:20:34 -0700 (PDT)
Message-Id: <658C52F1-025A-484D-8C7C-646D0B974B58@gmail.com>
From: Steven Trotter <stevetrot@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <a03a0f1a0810172044o787b3ffy4e53db4ff8c84c9@mail.gmail.com>
Content-Type: multipart/alternative;
	boundary=Apple-Mail-1--935391801
X-Mailer: iPhone Mail (5F136)
Mime-Version: 1.0 (iPhone Mail 5F136)
Date: Sat, 18 Oct 2008 13:20:25 +0100
References: <48f88469.4403be0a.4f8a.ffffe15a@mx.google.com>
	<a03a0f1a0810172044o787b3ffy4e53db4ff8c84c9@mail.gmail.com>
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
X-List-Received-Date: Sat, 18 Oct 2008 12:20:40 -0000


--Apple-Mail-1--935391801
Content-Type: text/plain;
	charset=us-ascii;
	format=flowed;
	delsp=yes
Content-Transfer-Encoding: 7bit

What does the configure script output for the lines that say

Checking build/host/target system type ...

Steve

On 18 Oct 2008, at 04:44, "Cameron Braid" <cameron@braid.com.au> wrote:

>
>
> On Fri, Oct 17, 2008 at 10:26 PM, James Shewey <jdshewey@gmail.com>  
> wrote:
> Grub does not manage ubuntu or debian's (or any other  
> distribution's) repositories and has no control  over how often  
> these distros recompile and update these packages. Only their own  
> codebase which is stored in their svn codebase. Debian'snewest  
> package is a little out of date, and ubuntu's newest  package is  
> _really_ out of date. This means that your patch may have already  
> installed your patch in the grub2 codebase and by installing fro  
> your distributon's repository, you wouldn't even know. This means  
> that you can  either  a) file a bug report with your distrbution and  
> wait for the package to propigate (which cold take up to 6 mos for  
> ubuntu for the jaunty jackalope 9.04 release and even longer for  
> debian, depending. You could speed this up by running the alpha  
> version of your distro, but this is not recommended.) or b) break  
> down and install from grub2 svn. Installing from svn is not very  
> hard. The commands are:
>
> svn co http://url
> Cd grub2
> ./configure
> make
> sudo make install
>
> You would need to look up the url for the grub svn though. Also be  
> aware that grub2 will not compile on a 64 bit system yet.
>
> cameronbraid@beast:grub2$ svn info
> Path: .
> URL: svn://svn.sv.gnu.org/grub/trunk/grub2
> Repository Root: svn://svn.sv.gnu.org/grub
> Repository UUID: d0de0278-0dc1-4c01-8a07-af38b3205e46
> Revision: 1886
> Node Kind: directory
> Schedule: normal
> Last Changed Author: robertmh
> Last Changed Rev: 1886
> Last Changed Date: 2008-10-05 20:51:23 +1000 (Sun, 05 Oct 2008)
>
> cameronbraid@beast:grub2$ uname -a
> Linux beast 2.6.24-19-generic #1 SMP Wed Aug 20 17:53:40 UTC 2008  
> x86_64 GNU/Linux
>
> Compiles fine for me
>
> Cameron
>
>
>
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
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel

--Apple-Mail-1--935391801
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: 7bit

<html><body bgcolor="#FFFFFF"><div>What does the configure script output for the lines that say</div><div><br></div><div>Checking build/host/target system type ...</div><div><br></div><div>Steve</div><div><br>On 18 Oct 2008, at 04:44, "Cameron Braid" &lt;<a href="mailto:cameron@braid.com.au">cameron@braid.com.au</a>> wrote:<br><br></div><div><span></span></div><blockquote type="cite"><div><div dir="ltr"><br><br><div class="gmail_quote">On Fri, Oct 17, 2008 at 10:26 PM, James Shewey <span dir="ltr">&lt;<a href="mailto:jdshewey@gmail.com"><a href="mailto:jdshewey@gmail.com">jdshewey@gmail.com</a></a>></span> wrote:<br><blockquote class="gmail_quote" style="border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
Grub does not manage ubuntu or debian's (or any other distribution's) repositories and has no control &nbsp;over how often these distros recompile and update these packages. Only their own codebase which is stored in their svn codebase. Debian'snewest package is a little out of date, and ubuntu's newest &nbsp;package is _really_ out of date. This means that your patch may have already installed your patch in the grub2 codebase and by installing fro your distributon's repository, you wouldn't even know. This means that you can &nbsp;either &nbsp;a) file a bug report with your distrbution and wait for the package to propigate (which cold take up to 6 mos for ubuntu for the jaunty jackalope 9.04 release and even longer for debian, depending. You could speed this up by running the alpha version of your distro, but this is not recommended.) or b) break down and install from grub2 svn. Installing from svn is not very hard. The commands are:<br>

<br>
svn co <a href="http://url" target="_blank"><a href="http://url">http://url</a></a><br>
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
From: <a href="mailto:jidanni@jidanni.org"><a href="mailto:jidanni@jidanni.org">jidanni@jidanni.org</a></a><br>
Sent: Wednesday, October 15, 2008 2:41 PM<br>
To: <a href="mailto:grub-devel@gnu.org"><a href="mailto:grub-devel@gnu.org">grub-devel@gnu.org</a></a><br>
Subject: Re: forgot passwd, cannot login, [rd]init=/bin/sh don't work<br>
<br>
Can somebody please integrate my patches? For the parent article and<br>
the "grub-install message should mention --recheck" article.<br>
<br>
I am a mere "apt-get install" user. I fear if I learn your whole<br>
source code system, and finally make an official patch, it too will<br>
fall on deaf ears.<br>
<br>
As I expect I will only have one patch per three years, please<br>
integrate it for me. Thanks.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org"><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank"><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a></a><br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href="mailto:Grub-devel@gnu.org"><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></a><br>
<a href="http://lists.gnu.org/mailman/listinfo/grub-devel" target="_blank"><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a></a><br>
</div></div></blockquote></div><br></div>
</div></blockquote><blockquote type="cite"><div><span>_______________________________________________</span><br><span>Grub-devel mailing list</span><br><span><a href="mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a></span><br><span><a href="http://lists.gnu.org/mailman/listinfo/grub-devel">http://lists.gnu.org/mailman/listinfo/grub-devel</a></span><br></div></blockquote></body></html>
--Apple-Mail-1--935391801--


