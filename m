Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RJAPS-0005Uc-7M
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2011 16:49:14 -0400
Received: from eggs.gnu.org ([140.186.70.92]:43791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAPO-0005PJ-Fh
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:49:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAPN-000787-6y
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:49:10 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:31825)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RJAPN-00077Z-2A
	for grub-devel@gnu.org; Wed, 26 Oct 2011 16:49:09 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p9QKn4xX008830
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 20:49:05 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p9QKn4aC010484
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 20:49:04 GMT
Received: from abhmt106.oracle.com (abhmt106.oracle.com [141.146.116.58])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p9QKmwTs009043
	for <grub-devel@gnu.org>; Wed, 26 Oct 2011 15:48:59 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 26 Oct 2011 13:48:58 -0700
Date: Wed, 26 Oct 2011 13:48:07 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Add prefix option to grub-mkconfig
In-Reply-To: <CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1110261347260.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A020207.4EA87241.0091:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Oct 2011 20:49:11 -0000

Hi,

  Personally, I'd love to see boot-directory go away also -- I think you should 
be able to specify the exact directory you want without worrying about /grub 
being appended.  Same goes for mkconfig.

   --S

Quoting Keshav P R, who wrote the following on Thu, 27 Oct 2011:

> Hi all,
>        As discussed in #grub irc, I think going the --boot-directory way as
> phcoder suggested will lead to unnecessary complexity. I would prefer
> directly mentioning the path to grub_prefix dir, as in case of uefi installs
> the prefix dir could be anything (/efi/grub, /efi/grub2, /efi/grub_custom,
> /efi/redhat, /efi/ubuntu etc.). Using --boot-directory in such a case also
> requires --bootloader-id etc. to be provided.
>       Proper GRUB_PREFIX is required for video.lst and locale_dir setting
> in grub.cfg. The patch with --prefix option is at
> http://pastie.org/2763921. Please give your views.
>
> Regards.
>
> Keshav
>

