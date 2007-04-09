Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hanbk-0007vu-EI
	for mharc-grub-devel@gnu.org; Mon, 09 Apr 2007 02:44:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hanbi-0007o2-6s
	for grub-devel@gnu.org; Mon, 09 Apr 2007 02:44:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hanbg-0007i1-Jm
	for grub-devel@gnu.org; Mon, 09 Apr 2007 02:44:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hanbg-0007hn-C5
	for grub-devel@gnu.org; Mon, 09 Apr 2007 02:44:04 -0400
Received: from an-out-0708.google.com ([209.85.132.240])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jerone@gmail.com>) id 1HanXr-0001J3-NI
	for grub-devel@gnu.org; Mon, 09 Apr 2007 02:40:08 -0400
Received: by an-out-0708.google.com with SMTP id b8so1495376ana
	for <grub-devel@gnu.org>; Sun, 08 Apr 2007 23:39:59 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=o2UanZOTYvy2+rE5kN6rbh9lMTVKeOx7N1xUsZG58GPPVHtiQ5bbdlYAf2OC9MIOYV9SbIR+Uh9ZzyZsOfTtVqqT8vuuc/a3JogiX45356kBmIq5Vob/51H11t9S/ABkpX/iwMZx2GkfEjOseEHOPJpNcgZVQg1XIEc/4n0jPPQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=N8NA4WMKEVPz9FC6MvfMGRJyNUQb/lSxIUxSBAstaZgq+RMFr5pB4fdRfoWOts0sSqlF4yDlNnDB/J8F2eWXayrGkO1BX5nn0ybmt1B9+GmKc4LBFLFDBK25/8lH1QchZFhXH2aCBDc3ngwLtgIjdYXLFQJmlKxe594jTO9drxE=
Received: by 10.100.109.13 with SMTP id h13mr3734779anc.1176100798111;
	Sun, 08 Apr 2007 23:39:58 -0700 (PDT)
Received: by 10.100.43.5 with HTTP; Sun, 8 Apr 2007 23:39:58 -0700 (PDT)
Message-ID: <9f50a7a00704082339q40a2efd8ha02a0bada5756e0b@mail.gmail.com>
Date: Mon, 9 Apr 2007 01:39:58 -0500
From: "Jerone Young" <jerone@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <4619D6CD.1030900@lockie.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4619D6CD.1030900@lockie.ca>
X-detected-kernel: Linux 2.6 (newer, 2)
Subject: Re: cojnfigure error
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
X-List-Received-Date: Mon, 09 Apr 2007 06:44:07 -0000

I plan to look into this problem this week actually. For some reason
_start is not defined for x86-64 when using -m32. This is needed for
some of the assembly code that is used. Not sure why exactly this is
happening...I just know it's happening :-)

On 4/9/07, James Lockie <bjlockie@lockie.ca> wrote:
> I get this:
> checking if start is defined by the compiler... no
> checking if _start is defined by the compiler... no
> configure: error: neither start nor _start is defined
>
> Linux x86_64.
> gcc (GCC) 4.1.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


