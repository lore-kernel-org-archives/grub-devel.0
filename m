Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSyP4-00072Y-6l
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 14:52:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSyP1-0006y1-MN
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:52:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSyOx-0006nv-2T
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:52:14 -0500
Received: from [199.232.76.173] (port=50701 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSyOw-0006ng-NL
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:52:10 -0500
Received: from mail-yw0-f177.google.com ([209.85.211.177]:44748)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NSyOw-0004bZ-7Z
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:52:10 -0500
Received: by ywh7 with SMTP id 7so10221120ywh.24
	for <grub-devel@gnu.org>; Thu, 07 Jan 2010 11:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=vV9Q7dktIyYEo/hpfaUs6XmElBLLkgoylQZTs45bmwE=;
	b=RT+2x+XHI5WeLpqV/bO4T1bhqvKA4wwbinFjGQ8UNCdPSR/9P5soBCgTnsm/4ivagS
	3fcGif7nGvr0ZUU9A1uaFgGYYmGv1sjXflD3hRg+GaMNwaO7/OBz5KHYen545udJ/3mI
	Etzb8q8aCgN3DGi220wEvFPGYpt9/tDKLMjaA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=tH6Dmtx33f1sXbN1ZJ2RCua33Ukp67Y70Gp9C8QIrbXOWpRyH7nVpdHgi7X02FKe6J
	GZorcTtPBPgY4AXGciovwXxuZqiKe5F8/TlZYmfLBOTpsF4VZ6G1MWem9vgP/kr4R39+
	QYjU/uKzmyNvo9XsAeYX0oAW6NvrFMcEMSXiQ=
Received: by 10.150.250.21 with SMTP id x21mr2212959ybh.181.1262893928177;
	Thu, 07 Jan 2010 11:52:08 -0800 (PST)
Received: from ?192.168.0.75? (cpe-24-174-183-197.satx.res.rr.com
	[24.174.183.197])
	by mx.google.com with ESMTPS id 5sm8923425yxd.53.2010.01.07.11.52.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 07 Jan 2010 11:52:07 -0800 (PST)
Message-ID: <4B463B66.30504@gmail.com>
Date: Thu, 07 Jan 2010 13:52:06 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4B42D75C.9000404@gmail.com> <20100107194031.GO12029@thorin>
In-Reply-To: <20100107194031.GO12029@thorin>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB Faq
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jan 2010 19:52:16 -0000

Robert Millan wrote:
> On Tue, Jan 05, 2010 at 12:08:28AM -0600, Bruce Dubbs wrote:
>> I've been working on grub.texi and I notice a reference to  
>> http://www.gnu.org/software/grub/grub-faq.html.  I will change that to
>> grub-2-faq.en.html before I submit it.
> 
> Actually, I'd rather ditch the old FAQ and replace it completely.
> 
> In general, references to "GRUB 2" need to disappear from the website, wiki
> and documentation.  Now that GRUB Legacy is completely obsolete it's not
> necessary to make the distinction in most contexts.
> 
> Would you be interested in adapting the website?

I can do that if I have permissions.

   -- Bruce




