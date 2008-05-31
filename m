Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2Yo5-00006t-1w
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 17:40:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2Yo3-00006k-QE
	for grub-devel@gnu.org; Sat, 31 May 2008 17:40:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2Yo3-00006X-D5
	for grub-devel@gnu.org; Sat, 31 May 2008 17:40:07 -0400
Received: from [199.232.76.173] (port=51094 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2Yo3-00006U-Av
	for grub-devel@gnu.org; Sat, 31 May 2008 17:40:07 -0400
Received: from aybabtu.com ([69.60.117.155]:42812)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2Yo3-0007nU-1W
	for grub-devel@gnu.org; Sat, 31 May 2008 17:40:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2YnT-0005qb-GX
	for grub-devel@gnu.org; Sat, 31 May 2008 23:39:31 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2Ynr-0004Ed-JE
	for grub-devel@gnu.org; Sat, 31 May 2008 23:39:55 +0200
Date: Sat, 31 May 2008 23:39:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080531213955.GA16256@thorin>
References: <20080531210535.GA14771@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080531210535.GA14771@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] UUID for FAT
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
X-List-Received-Date: Sat, 31 May 2008 21:40:08 -0000

On Sat, May 31, 2008 at 11:05:35PM +0200, Robert Millan wrote:
> +  if (data)
> +    {
> +      *uuid = grub_malloc (40 + sizeof ('\0'));
> +      grub_sprintf (*uuid, "%04x-%04x", data->uuid[1], data->uuid[0]);

Woops, should be `9' here instead of `40' like the ext2 one.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


