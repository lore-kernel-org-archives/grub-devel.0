Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HHSlE-00070f-Ad
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2007 17:38:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HHSlC-00070a-RI
	for grub-devel@gnu.org; Wed, 14 Feb 2007 17:37:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HHSlA-00070N-E6
	for grub-devel@gnu.org; Wed, 14 Feb 2007 17:37:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HHSlA-00070F-8S
	for grub-devel@gnu.org; Wed, 14 Feb 2007 17:37:56 -0500
Received: from nf-out-0910.google.com ([64.233.182.188])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HHSl9-0006n9-R3
	for grub-devel@gnu.org; Wed, 14 Feb 2007 17:37:56 -0500
Received: by nf-out-0910.google.com with SMTP id h2so972535nfe
	for <grub-devel@gnu.org>; Wed, 14 Feb 2007 14:37:54 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:references:x-google-sender-auth;
	b=i5igPmZYTcHvxx5kaNoGkO39ZeK9Il2Ksg9FBOOPHkpgos9YcGHNUrNOisSI+IIwdPI90Ciffx3cF5XkuYnzh+3/Z7nwnIjr4D3YRdeW7zZxO4BXLr7Zpq7DkZhfWRwP1wpX5iFRvWvg8lztnnx9zoW8VzZj5C8yPexjz0Dizaw=
Received: by 10.82.163.13 with SMTP id l13mr1706142bue.1171492674476;
	Wed, 14 Feb 2007 14:37:54 -0800 (PST)
Received: by 10.82.160.15 with HTTP; Wed, 14 Feb 2007 14:37:54 -0800 (PST)
Message-ID: <ef4cc8c10702141437j6eedca25pd7a38fe0f2e6386@mail.gmail.com>
Date: Wed, 14 Feb 2007 14:37:54 -0800
From: "Patrick Connolly" <patrickc@alumni.ucsd.edu>
Sender: pjc999@gmail.com
To: grub-devel@gnu.org
In-Reply-To: <20070213194110.GB2142@greenwood>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_127116_14899623.1171492674305"
References: <ef4cc8c10702081125g72b0a681k347e1f2a2d33186a@mail.gmail.com>
	<20070213194110.GB2142@greenwood>
X-Google-Sender-Auth: c23a0d9212a32416
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Adapting GRUB to boot directly from RAM in protected mode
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
X-List-Received-Date: Wed, 14 Feb 2007 22:37:59 -0000

------=_Part_127116_14899623.1171492674305
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Thanks for the suggestion, but changing the BIOS is not an option.  This is
for customer support; it's intended to boot on already-purchased customer
units without changing their unit in any way.

Patrick



On 2/13/07, Uwe Hermann <uwe@hermann-uwe.de> wrote:
>
>
> You might want to have a look at LinuxBIOS, it seems like it can do what
> you want: http://linuxbios.org
>

------=_Part_127116_14899623.1171492674305
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Thanks for the suggestion, but changing the BIOS is not an option.&nbsp; This is for customer support; it&#39;s intended to boot on already-purchased customer units without changing their unit in any way.</div><span class="sg">

<div>&nbsp;</div>
<div>Patrick<br>&nbsp;</div></span><br><br>
<div><span class="gmail_quote">On 2/13/07, <b class="gmail_sendername">Uwe Hermann</b> &lt;<a href="mailto:uwe@hermann-uwe.de">uwe@hermann-uwe.de</a>&gt; wrote:</span>
<blockquote class="gmail_quote" style="PADDING-LEFT: 1ex; MARGIN: 0px 0px 0px 0.8ex; BORDER-LEFT: #ccc 1px solid"><br>You might want to have a look at LinuxBIOS, it seems like it can do what<br>you want: <a href="http://linuxbios.org">
http://linuxbios.org</a><br></blockquote></div>

------=_Part_127116_14899623.1171492674305--


