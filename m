Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMtUm-0001Mv-7S
	for mharc-grub-devel@gnu.org; Wed, 06 Feb 2008 18:16:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMtUk-0001K8-Am
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:15:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMtUi-0001Jl-UF
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:15:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMtUi-0001Jf-Q5
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:15:56 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JMtUi-0005wP-Jz
	for grub-devel@gnu.org; Wed, 06 Feb 2008 18:15:56 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JMtUb-000356-Cs
	for grub-devel@gnu.org; Thu, 07 Feb 2008 00:15:50 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JMtSr-0004be-4L
	for grub-devel@gnu.org; Thu, 07 Feb 2008 00:14:01 +0100
Date: Thu, 7 Feb 2008 00:14:01 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080206231401.GA17655@thorin>
References: <20080206211840.GA13360@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080206211840.GA13360@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix for partmap detection on RAID/LVM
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
X-List-Received-Date: Wed, 06 Feb 2008 23:15:58 -0000

On Wed, Feb 06, 2008 at 10:18:40PM +0100, Robert Millan wrote:
> +      while (list)
> +	{
> +	  probe_partmap (list->disk);
> +	  list = list->next;
> +	}

Ah yes, I forgot to free() the structure here.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


