Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdmPJ-00018L-Fh
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 10:44:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdmPH-00017F-84
	for grub-devel@gnu.org; Wed, 19 Aug 2009 10:44:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdmPC-00014R-6f
	for grub-devel@gnu.org; Wed, 19 Aug 2009 10:44:54 -0400
Received: from [199.232.76.173] (port=43457 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdmPB-000144-St
	for grub-devel@gnu.org; Wed, 19 Aug 2009 10:44:49 -0400
Received: from rv-out-0708.google.com ([209.85.198.244]:59734)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MdmPB-0004ay-8e
	for grub-devel@gnu.org; Wed, 19 Aug 2009 10:44:49 -0400
Received: by rv-out-0708.google.com with SMTP id f25so1781219rvb.6
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 07:44:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=OYYcW7Qi6f3rSo/Js5gHOK521gTd2JDQejaoYWisyrg=;
	b=IIrnInCrnhPe8WXfmkLTANVjvS9yd8HfeLEgWTErlj4gqQ4nbzsUaZLgADa3C41ypL
	+C8f07bFW2dLlOpB2ecVWkqxbuWWPbAK9v3vfg4jHFkJzRASznB9/kTjGgd4No21ZWHE
	ytj2nrmsTrL03LoNPhChwcmclwAsox67SSlac=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=MpjJRqDW1JA/tlXA+gERTZwqjG+Q0nefRdSOyK6y3odbuFnu6d3FB48GFGtDKYSKcj
	an404oPPup97GU2ncEZWdN1XW5pKAnRKfyxto/szRXAgWd5xdDWc19cbRfc8mcaiK5CX
	qA1YgccrVej4rFhevINHJGPcE2JbGYzgpjJhk=
MIME-Version: 1.0
Received: by 10.141.41.17 with SMTP id t17mr202504rvj.223.1250693087588; Wed, 
	19 Aug 2009 07:44:47 -0700 (PDT)
In-Reply-To: <d7ead6de0908190730h7277ff5cv47fcdbe824eb802a@mail.gmail.com>
References: <ca0f59980908190205w3dbbe42eva9a13c6836663a8b@mail.gmail.com>
	<d7ead6de0908190245p111497d3j4edb5e108ffbb01f@mail.gmail.com>
	<a5d587fb0908190258j464d033t13791cdd5afa3847@mail.gmail.com>
	<d7ead6de0908190313n192b368dlc20f5e8fcf61b846@mail.gmail.com>
	<a5d587fb0908190334t5b62f415u2aaeae5851a71e82@mail.gmail.com>
	<ca0f59980908190722x4d7f521fxcaa6899d1b376d93@mail.gmail.com>
	<d7ead6de0908190730h7277ff5cv47fcdbe824eb802a@mail.gmail.com>
Date: Wed, 19 Aug 2009 22:44:47 +0800
Message-ID: <ca0f59980908190744j62242093j5ece275b43aab22a@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFC] Redesign of the menu system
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
X-List-Received-Date: Wed, 19 Aug 2009 14:44:55 -0000

On Wed, Aug 19, 2009 at 10:30 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
> On Wed, Aug 19, 2009 at 4:22 PM, Bean<bean123ch@gmail.com> wrote:
>> Hi,
>>
>> Some clarification about the XML/CSS format:
>>
>> First of all, the internal representation of component is tree-like
>> structure, which is quite natural to XML, we can create the tree while
>> parsing. Besides, we don't need to implement the full specification of
>> XML/CSS, just a subset that works for us.
>>
>> And as stated previously, XML/CSS is not the only interface. It's
>> primarily used for normal user. As XML/CSS is wildly used, user can
>> open the configuration file and get a general idea of what's it about.
>> But for advanced users, he may decide to configure the menu in
>> grub.cfg, in this case, XML is definitely not suitable as it conflicts
>> with existing syntax, and the {} syntax would be fine.
>>
> The problem of XML/CSS is that they can't be modified on the fly by
> commands from shell. You need to have an OS booted to do that. Because
> of that I see no benefit from supporting XM in grub itself. If you
> want to allow menu interface creation with XML+CSS which can be good
> thing you can create a converter running in userspace and this way you
> can reuse existing XML and CSS libraries. Then in grub the resulting
> format can be loaded using "source" command

Hi,

XML/CSS is only used for the represent of initial layout, you can
manipulate the tree after it's created. For example:

# Add static content
load_xml menu.xml
# Add dynamic content
...

It's like using html for page layout, and javascript for interaction.
There is no conflict between the two.

About the converter, it could cause more trouble than it solves.
XML/CSS can be written using plain text editor. while the converter
needs to be compiled or  depend on other program, and it needs to be
rerun every time XML/CSS is changed, this could be quite troublesome.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


