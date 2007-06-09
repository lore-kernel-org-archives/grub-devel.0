Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hwuwn-0004cP-Sh
	for mharc-grub-devel@gnu.org; Sat, 09 Jun 2007 03:01:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hwuwm-0004c8-44
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:01:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hwuwk-0004bw-Og
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:01:14 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hwuwk-0004bt-IR
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:01:14 -0400
Received: from ug-out-1314.google.com ([66.249.92.170])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1Hwuwk-00059H-2V
	for grub-devel@gnu.org; Sat, 09 Jun 2007 03:01:14 -0400
Received: by ug-out-1314.google.com with SMTP id 34so1231940ugf
	for <grub-devel@gnu.org>; Sat, 09 Jun 2007 00:01:12 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=s1YltsB/TPSAvKRZTJDRS2dNOoiY7i6chHFUhb5YvNiaxJhMdZ3yMAxLhH8ii8VG/q9o3wjo2kV/gM+5SrkCGH5K8ySMxvd2Hq5d4SLZpQA/3sMv9f9xYJTpBuFcskiR4nxGbwYVol7jtmgq7iylrN8+vMsm+GAWUrTRloi3RAs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=AVdgpZhw9Be3pmbPiy0uCCZjqPbV9+eMsaNcBO7HXEFcFii0TNVZVCLsZqAPSSwF6jb0HU226OfgkbRzvtD6uX+IsScmz2nkcVyB/qy149qpK0sbkQjlKIgsM6kViwmt4Qd7c11Tn1dN9CCDe9pwBhMh5tEwHkbmKJ9inni/xzE=
Received: by 10.78.132.2 with SMTP id f2mr1513787hud.1181372472626;
	Sat, 09 Jun 2007 00:01:12 -0700 (PDT)
Received: by 10.78.197.16 with HTTP; Sat, 9 Jun 2007 00:01:12 -0700 (PDT)
Message-ID: <8c0c43de0706090001p58ec6fb4nf5d6ed14da6dd4a1@mail.gmail.com>
Date: Sat, 9 Jun 2007 03:01:12 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20070609053747.GA9868@ws3.vdp.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20070608040212.GA2257@ws3.vdp.com>
	<20070609053747.GA9868@ws3.vdp.com>
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Re: Variable assignment not working as expected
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
X-List-Received-Date: Sat, 09 Jun 2007 07:01:16 -0000

On 09/06/07, Bean <bean123@126.com> wrote:
> I try the following command:
>
> set AA=1
> set BB=$AA

Taking a quick look at command.c where the "set" command is defined,
it doesn't look like that feature is implemented. Even in grub_env_set
in env.c it isn't implemented.

I'm willing to implement this feature... Where do you, devs, think
this would be better suited? In the set command, or in the
grub_env_set function?

>
> then type set, it shows:
>
> AA=1
> BB=
>
> should the value of BB be 1 ?
>
> BTW, i notice that echo.c exists, but no echo.mod is generated.

Because echo is such a "core" command it is built right into the kernel AFAIK...

Cheers!

-- 
Alex Roman <alex.roman@gmail.com>


