Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HVZNs-0001iG-Hf
	for mharc-grub-devel@gnu.org; Sun, 25 Mar 2007 16:32:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HVZNq-0001hu-KA
	for grub-devel@gnu.org; Sun, 25 Mar 2007 16:32:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HVZNo-0001gy-2p
	for grub-devel@gnu.org; Sun, 25 Mar 2007 16:32:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HVZNn-0001gm-Vy
	for grub-devel@gnu.org; Sun, 25 Mar 2007 15:32:08 -0500
Received: from nf-out-0910.google.com ([64.233.182.189])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jay@gmail.com>) id 1HVZLd-00065q-57
	for grub-devel@gnu.org; Sun, 25 Mar 2007 16:29:53 -0400
Received: by nf-out-0910.google.com with SMTP id n15so2584121nfc
	for <grub-devel@gnu.org>; Sun, 25 Mar 2007 13:29:52 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=XPs570lG26xMk9URNfGHD495FiOWjnS+Din9LhFKwzBVemqv6BXRPL0w3rhEd+WsgtFq1lUK0hzL46KAII+I5T7dHd/nPJWvYmThOXcJ/IzmdcpOs9yBUPOUPzrlKBRsAdRm58aBtKmSoGvK85NiOem4/BCbDozgI2HtBJoah70=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:sender:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references:x-google-sender-auth;
	b=mycZDLS4hm1IEHSk+gRIJdDK/0yXIowF8olCTJhnlRR+w31LT3YD+9F6wIRa2HZRy6pnLZEgJPmzYfiTj93umuvh0jhj4sgOEjKYETCmu0FRgs2o3zbjIzRgJ1drmqMrgMkrWbPMyUSUD+H6h7Wq4M6SxRBtHupdoPfMpOe7WME=
Received: by 10.82.136.4 with SMTP id j4mr12095507bud.1174854592125;
	Sun, 25 Mar 2007 13:29:52 -0700 (PDT)
Received: by 10.82.178.16 with HTTP; Sun, 25 Mar 2007 13:29:52 -0700 (PDT)
Message-ID: <c5df85930703251329k511ff6dcsac5282334b95f77f@mail.gmail.com>
Date: Sun, 25 Mar 2007 21:29:52 +0100
From: "James Youngman" <jay@gnu.org>
Sender: jay@gmail.com
To: "The development of GRUB 2" <grub-devel@gnu.org>, 
	"Yoshinori K. Okuji" <okuji@enbug.org>
In-Reply-To: <200703242357.44745.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <e12e59640703230823l6719006blafc599e017b367e3@mail.gmail.com>
	<e12e59640703230846o3a948dcdk2b6f9bbdd4a9d82a@mail.gmail.com>
	<200703242357.44745.okuji@enbug.org>
X-Google-Sender-Auth: c030575e56246332
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Cc: 
Subject: Re: Two SoC ideas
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
X-List-Received-Date: Sun, 25 Mar 2007 20:32:11 -0000

On 3/24/07, Yoshinori K. Okuji <okuji@enbug.org> wrote:

> Theoretically speaking, nothing prevents GRUB from doing that. But this
> illustrates that GRUB must deal with writing very carefully, and the
> semantics depends on each filesystem. I do not know if a kind of volume
> manager, such as LVM, performs this kind of check, but if it does, we need to
> support it as well.

Software RAID mirrors may also be a problem.

James.


