Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLQA0-0000cP-Gf
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 18:16:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLQ9z-0000cK-R4
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:16:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLQ9z-0000c2-BL
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:16:43 -0400
Received: from [199.232.76.173] (port=42169 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLQ9z-0000bz-8O
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:16:43 -0400
Received: from aybabtu.com ([69.60.117.155]:47476)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KLQ9z-0004hq-6F
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:16:43 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KLQ45-0003Cd-Bb
	for grub-devel@gnu.org; Wed, 23 Jul 2008 00:10:38 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KLQ90-0004Kt-Im
	for grub-devel@gnu.org; Wed, 23 Jul 2008 00:15:42 +0200
Date: Wed, 23 Jul 2008 00:15:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080722221542.GE15825@thorin>
References: <672930.33012.qm@web31605.mail.mud.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <672930.33012.qm@web31605.mail.mud.yahoo.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Traces Scrolling - Grub2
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
X-List-Received-Date: Tue, 22 Jul 2008 22:16:44 -0000

On Tue, Jul 22, 2008 at 08:55:48AM -0700, Viswesh S wrote:
> Hi,
>  
> Enabling more traces in Grub2 doesnt help too much, as the screen will have only the last certain traces.
>  
> Is there anyway I can see all the traces.
>  
> Thanks,
>  
> Viswesh.
>  
> ps:- If there is a previous thread on this,let me know.

I'm not sure I understood your question, but if I did, I think you want to use:

  set pager=1

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


