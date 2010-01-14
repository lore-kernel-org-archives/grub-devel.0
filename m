Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NVQWd-00005v-VO
	for mharc-grub-devel@gnu.org; Thu, 14 Jan 2010 09:18:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NVQWc-0008Vs-DQ
	for grub-devel@gnu.org; Thu, 14 Jan 2010 09:18:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NVQWX-0008P7-Sy
	for grub-devel@gnu.org; Thu, 14 Jan 2010 09:18:14 -0500
Received: from [199.232.76.173] (port=52855 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NVQWX-0008Ou-G7
	for grub-devel@gnu.org; Thu, 14 Jan 2010 09:18:09 -0500
Received: from mail-qy0-f178.google.com ([209.85.221.178]:37372)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bvk.groups@gmail.com>) id 1NVQWX-0001eX-78
	for grub-devel@gnu.org; Thu, 14 Jan 2010 09:18:09 -0500
Received: by mail-qy0-f178.google.com with SMTP id 8so13229499qyk.24
	for <grub-devel@gnu.org>; Thu, 14 Jan 2010 06:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=MJsUV6QTSYyLY6UlGQVq0w2KZebOqz/XnZwGTWwA+FI=;
	b=vok73JIFwGsEOvyD9+b/pqT1XhxTkQVmkwyIEeu8xcwPm2J05LpUj4pVniWvdyWk0c
	npUb6S7FSoc+UkpQayy0R+kBrw14dStpp+K2I/n21va6wYzEBUQcxZZSYe9rKS6CSSyd
	Bh1R+DhwYcAeVKV1klCfIbLEtZ+s4T6ubTOUM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=p5+HZ2o2ZDvQcFb8zVObopHflkB81jrFBBfYXjHX/O4zG91NDIIPX0iGg2w+/JnnrY
	u6YyQyJhngKFeBsx5sKfQZgClAHfIO3PerLAmolJXBFcbmT3sm5xoxCyLj3Bb8Fc3E7P
	SqI50OIoLZ74MSHYFmLm1KoyDZMHTQETyWtuw=
MIME-Version: 1.0
Received: by 10.220.122.19 with SMTP id j19mr873351vcr.108.1263478688875; Thu, 
	14 Jan 2010 06:18:08 -0800 (PST)
In-Reply-To: <d019d53c1001120224o11e3670mb2956a37a21436c4@mail.gmail.com>
References: <d019d53c1001080813p24f2999as3cfd3af56ef535bc@mail.gmail.com>
	<d019d53c1001092157l75fd6bf7ta990f2504eb4c0df@mail.gmail.com>
	<d019d53c1001120224o11e3670mb2956a37a21436c4@mail.gmail.com>
Date: Thu, 14 Jan 2010 19:48:08 +0530
Message-ID: <d019d53c1001140618m609ce12buc321c47f314c9967@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATC] Unit testing framework adjusted over trunk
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
X-List-Received-Date: Thu, 14 Jan 2010 14:18:15 -0000

Hi,


This has been committed to trunk with some minor changes.  Its been
reviewed by Vladimir (over IRC).



thanks,
-- 
bvk.chaitanya


