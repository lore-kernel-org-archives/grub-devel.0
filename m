Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtncQ-0002D7-4P
	for mharc-grub-devel@gnu.org; Wed, 07 May 2008 13:39:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtncO-0002Cz-Cr
	for grub-devel@gnu.org; Wed, 07 May 2008 13:39:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtncL-0002Cm-Uj
	for grub-devel@gnu.org; Wed, 07 May 2008 13:39:51 -0400
Received: from [199.232.76.173] (port=45707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtncL-0002Ci-Rf
	for grub-devel@gnu.org; Wed, 07 May 2008 13:39:49 -0400
Received: from ti-out-0910.google.com ([209.85.142.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JtncL-0000sK-A6
	for grub-devel@gnu.org; Wed, 07 May 2008 13:39:49 -0400
Received: by ti-out-0910.google.com with SMTP id u5so133971tia.10
	for <grub-devel@gnu.org>; Wed, 07 May 2008 10:39:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=zS0CnZMg5/qwC6jMWeDRjDh9sJ/GEH4rpziorEy7yaQ=;
	b=XeZi4g8s2A+VKZNTPTa/vEIb1kBQJGTOH4iZrDlu7deRWzLE0kOHP38nSHh37C3DjJRcNTBuhVJq7jYE4UMRTTucZMC+RCt14qy3iZLZcbSuIP+jHi+FD0qeAHjNplxRjQp73mM7mHlfJSMHbWSJhu5/pHfXN9b4RNCLKSWZtSs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=xPTYxuLnenCsFiCVFjac9yiEoF+qqe70XMWXZLN796wNVckkBuPAs0IFZiMEMX0SB6FtUYo/1qd5nPSzjbX0EeSKofMiNs1Z7oeaWnjyzgt70L0SIlwvKwYwekeU0UbulnC8YJC570QGM8ku7yDVAESJhrgdgprTTKrO0ho5k0o=
Received: by 10.110.41.17 with SMTP id o17mr219512tio.5.1210181987238;
	Wed, 07 May 2008 10:39:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Wed, 7 May 2008 10:39:47 -0700 (PDT)
Message-ID: <ca0f59980805071039oe1c098ao9048ec39e1e22e19@mail.gmail.com>
Date: Thu, 8 May 2008 01:39:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1210180970.2321.17.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <4807AA02.1020909@mail.berlios.de> <20080418132858.GH29226@thorin>
	<480A02F3.7000504@mail.berlios.de> <20080420100713.GA16764@thorin>
	<1208773866.29071.11.camel@dv> <20080506151800.GA25697@thorin>
	<1210088628.2796.14.camel@dv> <20080507130307.GD16492@thorin>
	<1210180970.2321.17.camel@dv>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: retiring device.map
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
X-List-Received-Date: Wed, 07 May 2008 17:39:52 -0000

On Thu, May 8, 2008 at 1:22 AM, Pavel Roskin <proski@gnu.org> wrote:
> On Wed, 2008-05-07 at 15:03 +0200, Robert Millan wrote:
>  > On Tue, May 06, 2008 at 11:43:48AM -0400, Pavel Roskin wrote:
>  > > On Tue, 2008-05-06 at 17:18 +0200, Robert Millan wrote:
>  > >
>  > > > I completely agree.  How do we go about this?  First of all we need support
>  > > > for labels, right?
>  > >
>  > > We have it already in the "search" command.  Of course, there is always
>  > > room for improvement.  GRUB doesn't recognize Linux swap labels.  It
>  > > cannot set root to, say, partition 3 on a disk where partition 1 has the
>  > > given label.
>  >
>  > Sorry, I was confusing labels with UUIDs.  The problem with labels is they're
>  > not garanteed to be unique, right?  So maybe we need support for UUIDs..
>
>  Right.

Yes, UUID can be useful, it's better to add it to grub2.

UUID itself is quite easy to get, but the question is how to integrate
it with the existing disk layer. I'm thinking of the following three
implementation:

1, Add a function pointer to fs structure to retrieve UUID, just like label.
2. Add a data pointer to the disk structure, the fs driver allocated
memory when it found UUID.
3. Use a separate module to handle UUID. fs driver that found UUID can
add disk to uuid mapping using exported service.

Would someone comment on the ideas ?

-- 
Bean


