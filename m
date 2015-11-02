Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZtMhk-0004k2-Ed
	for mharc-grub-devel@gnu.org; Mon, 02 Nov 2015 16:31:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <junio@pobox.com>) id 1ZtIC0-0000Po-3n
	for grub-devel@gnu.org; Mon, 02 Nov 2015 11:42:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <junio@pobox.com>) id 1ZtIBv-00071O-Sv
	for grub-devel@gnu.org; Mon, 02 Nov 2015 11:42:48 -0500
Received: from pb-smtp0.int.icgroup.com ([208.72.237.35]:60390
	helo=sasl.smtp.pobox.com) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <junio@pobox.com>)
	id 1ZtIBv-00071I-PM; Mon, 02 Nov 2015 11:42:43 -0500
Received: from sasl.smtp.pobox.com (unknown [127.0.0.1])
	by pb-smtp0.pobox.com (Postfix) with ESMTP id C22BA26FCB;
	Mon,  2 Nov 2015 11:42:42 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha1; c=relaxed; d=pobox.com; h=from:to:cc
	:subject:references:date:in-reply-to:message-id:mime-version
	:content-type; s=sasl; bh=RXbhTdwLbFt/RE5KnB/xNHJowBI=; b=i4ou9s
	U3If6/q4r3O/Qx9jevL+uxRRHK6QmdRYYy7BVv2RFCFCzY6WySpx8QVs8A/scBh3
	98KG6NP6268asxkDvz32u9x3rmC+DrrvVO7SGCb8IoBLxGFi5d/wgKIGvPPfGGPD
	oUqKyaHIQl8lvAdAFdJ4P4LhZTz7FH2gm9H84=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=pobox.com; h=from:to:cc
	:subject:references:date:in-reply-to:message-id:mime-version
	:content-type; q=dns; s=sasl; b=wEGU573w0lla8wfSGnM9rot8uSRN8CyS
	3Rb3QX6qIoQdhgdX3x3WTmbX68nhgUOr7w5ZIa4ATM/QfpWzEnMYSYlpVtI0bm2R
	PIUlrcV0MeYPdjIoBpT7H23X6pDxREH9vPKDdVzxIRTqkBIQaj6p90nI3+qncVU0
	N6PuDREAYJE=
Received: from pb-smtp0.int.icgroup.com (unknown [127.0.0.1])
	by pb-smtp0.pobox.com (Postfix) with ESMTP id BAAD926FCA;
	Mon,  2 Nov 2015 11:42:42 -0500 (EST)
Received: from pobox.com (unknown [216.239.45.64])
	(using TLSv1.2 with cipher DHE-RSA-AES128-SHA (128/128 bits))
	(No client certificate requested)
	by pb-smtp0.pobox.com (Postfix) with ESMTPSA id 4465B26FC3;
	Mon,  2 Nov 2015 11:42:42 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Subject: Re: Anonymous commit (empty Author and Committer)
References: <56337DF8.5050802@gmail.com> <5633CDCD.10004@gmail.com>
	<5633CE60.8060907@gmail.com> <5633D0C7.2020709@gmail.com>
	<20151030205955.GC21923@csclub.uwaterloo.ca>
	<56345076.30207@gmail.com>
	<20151102151123.GF21923@csclub.uwaterloo.ca>
Date: Mon, 02 Nov 2015 08:42:41 -0800
In-Reply-To: <20151102151123.GF21923@csclub.uwaterloo.ca> (Lennart Sorensen's
	message of "Mon, 2 Nov 2015 10:11:23 -0500")
Message-ID: <xmqq37wofj3y.fsf@gitster.mtv.corp.google.com>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/24.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
X-Pobox-Relay-ID: BC7F72B8-8180-11E5-96E4-6BD26AB36C07-77302942!pb-smtp0.pobox.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 208.72.237.35
X-Mailman-Approved-At: Mon, 02 Nov 2015 16:31:50 -0500
Cc: The development of GNU GRUB <grub-devel@gnu.org>, git@vger.kernel.org,
	savannah-users@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 02 Nov 2015 16:42:49 -0000

"Lennart Sorensen" <lsorense@csclub.uwaterloo.ca> writes:

> On Sat, Oct 31, 2015 at 08:24:06AM +0300, Andrei Borzenkov wrote:
>> If we decide to fix this commit it is better done now, while it is the last
>> one. It is annoying but do you have suggestion how it can be done
>> differently?
>
> Well the only options are:
>
> 1) Leave it alone
> 2) Break the tree of anyone that already pulled.  (Posting instructions on
> how to fix it would at least be nice then).
>
> Not sure how many people regularly pull the tree.

Is the discussion still require attention by Git folks for their
help?  If not, could you take this back to savannah specific mailing
list?

Thanks.

