Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LCb3v-0008LO-9j
	for mharc-grub-devel@gnu.org; Tue, 16 Dec 2008 09:38:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LCb3s-0008IJ-40
	for grub-devel@gnu.org; Tue, 16 Dec 2008 09:38:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LCb3q-0008Gw-FV
	for grub-devel@gnu.org; Tue, 16 Dec 2008 09:38:11 -0500
Received: from [199.232.76.173] (port=51552 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LCb3q-0008Gf-33
	for grub-devel@gnu.org; Tue, 16 Dec 2008 09:38:10 -0500
Received: from mail-bw0-f12.google.com ([209.85.218.12]:53795)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LCb3p-000267-KE
	for grub-devel@gnu.org; Tue, 16 Dec 2008 09:38:09 -0500
Received: by bwz5 with SMTP id 5so6848002bwz.18
	for <grub-devel@gnu.org>; Tue, 16 Dec 2008 06:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=RLfZ99ZyRPzRniyd11u/GldGb8Y58f/7UO6dlZac720=;
	b=mHBXESxIV+HJYwovA9cfc/laqhsMAX8uxhE8qsODqjMvxvPoDvhTCVzClM+CBe/A4G
	jNbEeGWBD6bJUZqnNnNkl9mEjSnjjJ4aTV9fDazr5r5pLSCY0FO2AkK7u3HukjB5MQLS
	/5CGJhjo+9awETohkeOY9l63ol6eOV7KO9UPA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=aSUEc/8j7zTlGEsDsGwYk3O3epNsgJh1RfsWqa3ikV7rizKUD7kZGn0458bNVIo74b
	Trce0tQC0iuxRDjXIpwfNrZW5RPZ4lF8YZPbJ4YV6vvxFKeXXAmgAibArTpSGvG8+kz7
	VMwtbF7RyNdWa57LyYqnvdTyDGJS2DOILZugg=
Received: by 10.223.113.83 with SMTP id z19mr7949389fap.74.1229438087839;
	Tue, 16 Dec 2008 06:34:47 -0800 (PST)
Received: from ?129.132.210.114? (vpn-global-dhcp3-114.ethz.ch
	[129.132.210.114])
	by mx.google.com with ESMTPS id y15sm2788947fkd.27.2008.12.16.06.34.45
	(version=SSLv3 cipher=RC4-MD5); Tue, 16 Dec 2008 06:34:46 -0800 (PST)
Message-ID: <4947BC85.3070007@gmail.com>
Date: Tue, 16 Dec 2008 15:34:45 +0100
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.18 (X11/20081125)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <48BD4C52.6040308@gmail.com>	<1220367299.23879.15.camel@localhost>	<48BD62BE.7090507@gmail.com>	<1220373059.23879.25.camel@localhost>	<48BD8847.9030502@gmail.com>	<1220386216.23879.55.camel@localhost>	<48BDBC96.3010602@gmail.com>	<1220398682.23879.70.camel@localhost>	<48BEC43A.1000309@nic.fi>	<48BECDDD.5040502@gmail.com>	<48BECF2A.4080703@nic.fi>	<1220566576.8537.5.camel@localhost>	<48C15AAF.1090007@gmail.com>	<48C58175.1010102@nic.fi>	<1220904693.13372.1.camel@localhost>	<48C58A35.3040409@nic.fi>	<1220907542.13372.5.camel@localhost>	<494661B3.4080402@gmail.com>
	<494688C1.50909@nic.fi>
In-Reply-To: <494688C1.50909@nic.fi>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Move kern/loader.c to boot.mod and add preboot_support
 (was Re: Sendkey patch)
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
X-List-Received-Date: Tue, 16 Dec 2008 14:38:12 -0000

I did. The discussion seems to simply have died out without any official 
response
Thanks
Vladimir 'phcoder' Serbinenko
Vesa Jääskeläinen wrote:
> phcoder wrote:
>> Hello,all. I was busy studying so wasn't watching the list. Is there a
>> particular reason why my patch still isn't incorporated?
> 
> Perhaps we didn't like the move of loader/boot core functionality out of
> kernel?
> 
> And I do not remember you describing in detail about interfaces and
> functional design of your idea.
> 
> Tip: use threaded view to browse messages.
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



