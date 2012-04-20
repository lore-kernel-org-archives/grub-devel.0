Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SLKoz-0007mq-Kn
	for mharc-grub-devel@gnu.org; Fri, 20 Apr 2012 16:52:49 -0400
Received: from eggs.gnu.org ([208.118.235.92]:39187)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SLKow-0007m4-SC
	for grub-devel@gnu.org; Fri, 20 Apr 2012 16:52:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SLKov-0004kP-2R
	for grub-devel@gnu.org; Fri, 20 Apr 2012 16:52:46 -0400
Received: from cdptpa-omtalb.mail.rr.com ([75.180.132.120]:20645)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <psusi@ubuntu.com>) id 1SLKou-0004j3-Uc
	for grub-devel@gnu.org; Fri, 20 Apr 2012 16:52:44 -0400
X-Authority-Analysis: v=2.0 cv=eq5dP/VX c=1 sm=0 a=/DbS/tiKggfTkRRHPZEB4g==:17
	a=Qsx_du5GiBkA:10 a=vnNYxAp2wzwA:10 a=S1A5HrydsesA:10
	a=8nJEP1OIZ-IA:10 a=mDV3o1hIAAAA:8 a=b4ULBws-Zxtv6IJbB2kA:9
	a=wPNLvfGTeEIA:10 a=ii61gXl28gQA:10
	a=/DbS/tiKggfTkRRHPZEB4g==:117
X-Cloudmark-Score: 0
X-Originating-IP: 67.78.168.186
Received: from [67.78.168.186] ([67.78.168.186:59637] helo=[10.1.1.230])
	by cdptpa-oedge02.mail.rr.com (envelope-from <psusi@ubuntu.com>)
	(ecelerity 2.2.3.46 r()) with ESMTP
	id FD/94-05935-A9CC19F4; Fri, 20 Apr 2012 20:52:42 +0000
Message-ID: <4F91CC9A.8070005@ubuntu.com>
Date: Fri, 20 Apr 2012 16:52:42 -0400
From: Phillip Susi <psusi@ubuntu.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1;
	rv:11.0) Gecko/20120327 Thunderbird/11.0.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Bug fix for ata.c
References: <CAF-6-Q0zr2KKEvegBS3BVAg-438yaxYQQObDBQSc71CpxJHfzw@mail.gmail.com>
In-Reply-To: <CAF-6-Q0zr2KKEvegBS3BVAg-438yaxYQQObDBQSc71CpxJHfzw@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 75.180.132.120
Cc: Bean <bean123ch@gmail.com>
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
X-List-Received-Date: Fri, 20 Apr 2012 20:52:48 -0000

Your mail client appears to be buggy:  it doesn't specify a User-Agent: 
header identifying what it is, and it set the mime type for the patch to 
application/octet-stream, causing it to be treated as a binary file and 
not viewable with the email.

On 4/16/2012 3:24 PM, Bean wrote:
> Hi everyone,
>
> This is a bug in the grub_ata_strncpy function. (main trunk r4220)
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel


