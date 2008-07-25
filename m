Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KML2L-00028J-1T
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 07:00:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KML2I-00027x-SE
	for grub-devel@gnu.org; Fri, 25 Jul 2008 07:00:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KML2G-000273-UY
	for grub-devel@gnu.org; Fri, 25 Jul 2008 07:00:34 -0400
Received: from [199.232.76.173] (port=55987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KML2G-00026q-EW
	for grub-devel@gnu.org; Fri, 25 Jul 2008 07:00:32 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:47206)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1KML2G-0008Na-41
	for grub-devel@gnu.org; Fri, 25 Jul 2008 07:00:32 -0400
Received: by ti-out-0910.google.com with SMTP id u5so1533733tia.10
	for <grub-devel@gnu.org>; Fri, 25 Jul 2008 04:00:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=JjXzaRFczyue4tc3QYohPNNRM6p45xDGxI7RLqeqJmw=;
	b=jixfayaKs9aNvcif/I5lJItREAlrLwuf4O9q44h268jZoEGsrHrd7oqyHb2ADvuxxT
	OssSDwAGBzHfHVlTWbPAV3UG/WL2IyQyRUT5JTyL628HtioQy7qS1w6MMscIlBVew1mm
	SS/NMIs9IfxvRfOiM+yZYhUsnJlTOwe5R4iYk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=ZGIkBAsKdOqYbI2S5OsqZIVMdliQRfGJ1r5t4XR4nXjpTsNp94MeUaR7AufyqARgUC
	i8tCnAVd7T9BA+RKu3tdDfgq7/w3ojrqmFLjTSjwIToHFw0L3XosfWWFsw9oawXK7FMr
	ZFgCtAZnFjORIMWCCsqSARJgcgOcN7lvSIve8=
Received: by 10.110.3.15 with SMTP id 15mr1651483tic.48.1216983630703;
	Fri, 25 Jul 2008 04:00:30 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 25 Jul 2008 04:00:30 -0700 (PDT)
Message-ID: <ca0f59980807250400k6f37f44dr4c8787fa83f5eee2@mail.gmail.com>
Date: Fri, 25 Jul 2008 19:00:30 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <add07c051ff6389158a199e0d0088382@ip6-localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980807250028r1a1f7632ka14f3a21481092f2@mail.gmail.com>
	<add07c051ff6389158a199e0d0088382@ip6-localhost>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Ignore case when opening files in FAT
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
X-List-Received-Date: Fri, 25 Jul 2008 11:00:35 -0000

On Fri, Jul 25, 2008 at 3:49 PM, Markus Halm <mh166@webdev-solutions.de> wrote:
> Hi,
>
>> +#define GRUB_FAT_MAXPATH     260
> I may be wrong, but AFAIK FAT only supports a length of 255 chars for
> filenames, including the path. So this should be set to 255 instead of 260.
> Or did I miss something?

Hi,

Well, this number is only used in grub_strncasecmp, it doesn't need to
be precise, just to make sure it's long enough. 255 is fine as well.

-- 
Bean


