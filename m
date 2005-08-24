Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1E7rk1-0001v2-2o
	for mharc-grub-devel@gnu.org; Wed, 24 Aug 2005 05:40:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1E7rjw-0001tV-Ug
	for grub-devel@gnu.org; Wed, 24 Aug 2005 05:40:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1E7rju-0001sq-9K
	for grub-devel@gnu.org; Wed, 24 Aug 2005 05:40:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1E7rgz-0000ii-85
	for grub-devel@gnu.org; Wed, 24 Aug 2005 05:37:09 -0400
Received: from [64.233.184.194] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1E7raY-0001tz-BE
	for grub-devel@gnu.org; Wed, 24 Aug 2005 05:30:30 -0400
Received: by wproxy.gmail.com with SMTP id i23so80764wra
	for <grub-devel@gnu.org>; Wed, 24 Aug 2005 02:29:26 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:disposition-notification-to:date:from:user-agent:x-accept-language:mime-version:to:subject:references:in-reply-to:content-type:content-transfer-encoding;
	b=WSFjS9hpjp1WZfcDS+kTBz7xEB+tCSSOeIF80mu2C2cP3lL2LHfhfAy8eKJHveaewY9wCm/VOwMs4cpfm6Tz8ws8C9WvFuJWKFF+IArxu2esNts1QaMdG9BH6XEDhkYQck7TC8CLnSfDPVWXN6ouMhEr9qs2/Z4/adB9zUsQ/0g=
Received: by 10.54.51.42 with SMTP id y42mr372291wry;
	Wed, 24 Aug 2005 02:29:26 -0700 (PDT)
Received: from ?192.168.1.100? ( [81.62.9.252])
	by mx.gmail.com with ESMTP id 24sm680610wrl.2005.08.24.02.29.25;
	Wed, 24 Aug 2005 02:29:26 -0700 (PDT)
Message-ID: <430C3DF0.7090105@gmail.com>
Date: Wed, 24 Aug 2005 11:29:20 +0200
From: Vladimir Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla Thunderbird 1.0.2-1.3.2 (X11/20050324)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4302332F.3070601@nic.fi>
	<36ea489896f5082561204f59879db5d8@penguinppc.org>
In-Reply-To: <36ea489896f5082561204f59879db5d8@penguinppc.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Subject: Re: Removal of conf/*.mk files?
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
X-List-Received-Date: Wed, 24 Aug 2005 09:40:13 -0000

Hollis Blanchard wrote:

>
> They might be there because not many people use ruby?
>
BUT CVS is for developpers, isn't it? conf/*.mk could be generated
for releases and ruby would be needed only for CVS version
                                                                        
                  Vladimir



