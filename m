Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LhX8a-0004vt-VJ
	for mharc-grub-devel@gnu.org; Wed, 11 Mar 2009 18:42:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LhX8Y-0004vS-Kw
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:42:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LhX8W-0004vG-MA
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:42:53 -0400
Received: from [199.232.76.173] (port=37764 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LhX8W-0004vD-Ji
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:42:52 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:31782)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LhX8W-0000oE-8u
	for grub-devel@gnu.org; Wed, 11 Mar 2009 18:42:52 -0400
Received: by fg-out-1718.google.com with SMTP id l27so61989fgb.30
	for <grub-devel@gnu.org>; Wed, 11 Mar 2009 15:42:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=qfWEjevasOlovYcTdeH21pAlMHQiwhGaecyT0YrCwg4=;
	b=Bju5sVgJRPhNjMNj/5RSqyrnDyexH8n+wHUsbOzDAgwjImWzU4LzslUFr41uE5sqOj
	RwPJwOWeZ6ujZDyq6qk+ksRj4L+jCv8NDuw8dGnu7Bgd8oGmUDpNnImWuuRPugr/2VCJ
	xc1zFV11S/liQIBSJEskHQCBB4IdqnYQLnGLM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=PP9IKWUZnMEcgMHJnClHbogHRkyInbgUVFSyhmUsMT+z8mlUeU1ZpDK8aNEtFBX4q8
	Kh/fOCYHQLLW8bdkHGYBKHY7uN3KFVjI2ElYiQ+t6R2j36iBD7CRFH75zsLWJ6w9gfWF
	Gl+5fccL+V0iwGUsG/LnQ/fFHX5KpVN7ttPGQ=
Received: by 10.86.65.9 with SMTP id n9mr6247159fga.61.1236811370941;
	Wed, 11 Mar 2009 15:42:50 -0700 (PDT)
Received: from ?192.168.1.2? (44-46.3-85.cust.bluewin.ch [85.3.46.44])
	by mx.google.com with ESMTPS id l19sm1091258fgb.37.2009.03.11.15.42.50
	(version=SSLv3 cipher=RC4-MD5); Wed, 11 Mar 2009 15:42:50 -0700 (PDT)
Message-ID: <49B83E6B.1040300@gmail.com>
Date: Wed, 11 Mar 2009 23:42:51 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.19 (X11/20090105)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <gp6th0$qlr$1@ger.gmane.org>
	<gp6u7p$sc8$1@ger.gmane.org>	<48f46e890903101858k73ca6673qc56dac25fad8d0d0@mail.gmail.com>	<gp8k24$d44$1@ger.gmane.org>
	<gp9d0l$ad1$1@ger.gmane.org> <gp9emh$f30$1@ger.gmane.org>
In-Reply-To: <gp9emh$f30$1@ger.gmane.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Boot delay when using grub.efi on Mac Mini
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
X-List-Received-Date: Wed, 11 Mar 2009 22:42:55 -0000

Grant Edwards wrote:
> On 2009-03-11, Grant Edwards <grante@visi.com> wrote:
> 
>> Moving grub from the EFI FAT32 partition to the HFS+ partition
>> eliminates the 30-second delay.  In this case the status looks
>> like this:
> 
> It's usable this way except it would be nice to have grub in a
> second parition.  That way if I break grub, I can still hold
> down the option key and select the OS-X HFS+ partition.
> 
You can always format an additional HFS+ partition

-- 

Regards
Vladimir 'phcoder' Serbinenko


